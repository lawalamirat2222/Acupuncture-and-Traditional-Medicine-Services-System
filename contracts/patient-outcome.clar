;; Patient Outcome Contract
;; Records treatment outcomes while maintaining patient privacy

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u300))
(define-constant ERR-OUTCOME-NOT-FOUND (err u301))
(define-constant ERR-INVALID-RATING (err u302))
(define-constant ERR-ALREADY-EXISTS (err u303))

;; Data Variables
(define-data-var next-outcome-id uint u1)

;; Data Maps
(define-map patient-outcomes
  { outcome-id: uint }
  {
    patient-hash: (buff 32), ;; Hashed patient identifier for privacy
    practitioner-id: uint,
    protocol-id: uint,
    treatment-date: uint,
    pre-treatment-score: uint,
    post-treatment-score: uint,
    improvement-percentage: uint,
    side-effects: (list 5 (string-ascii 50)),
    patient-satisfaction: uint,
    follow-up-required: bool,
    notes: (string-ascii 300),
    recorded-by: principal,
    recorded-at: uint
  }
)

(define-map outcome-metrics
  { practitioner-id: uint, protocol-id: uint }
  {
    total-treatments: uint,
    average-improvement: uint,
    satisfaction-average: uint,
    side-effect-rate: uint,
    last-updated: uint
  }
)

(define-map patient-consent
  { patient-hash: (buff 32) }
  {
    research-consent: bool,
    data-sharing-consent: bool,
    anonymized-reporting: bool,
    consent-date: uint
  }
)

;; Read-only functions
(define-read-only (get-outcome (outcome-id uint))
  (map-get? patient-outcomes { outcome-id: outcome-id })
)

(define-read-only (get-practitioner-metrics (practitioner-id uint) (protocol-id uint))
  (map-get? outcome-metrics { practitioner-id: practitioner-id, protocol-id: protocol-id })
)

(define-read-only (get-patient-consent (patient-hash (buff 32)))
  (map-get? patient-consent { patient-hash: patient-hash })
)

(define-read-only (calculate-improvement (pre-score uint) (post-score uint))
  (if (> pre-score u0)
    (if (>= post-score pre-score)
      (/ (* (- post-score pre-score) u100) pre-score)
      u0
    )
    u0
  )
)

;; Public functions
(define-public (record-patient-consent
  (patient-hash (buff 32))
  (research-consent bool)
  (data-sharing-consent bool)
  (anonymized-reporting bool)
)
  (begin
    (map-set patient-consent
      { patient-hash: patient-hash }
      {
        research-consent: research-consent,
        data-sharing-consent: data-sharing-consent,
        anonymized-reporting: anonymized-reporting,
        consent-date: block-height
      }
    )
    (ok true)
  )
)

(define-public (record-outcome
  (patient-hash (buff 32))
  (practitioner-id uint)
  (protocol-id uint)
  (pre-treatment-score uint)
  (post-treatment-score uint)
  (side-effects (list 5 (string-ascii 50)))
  (patient-satisfaction uint)
  (follow-up-required bool)
  (notes (string-ascii 300))
)
  (let (
    (outcome-id (var-get next-outcome-id))
    (improvement (calculate-improvement pre-treatment-score post-treatment-score))
  )
    (asserts! (<= patient-satisfaction u10) ERR-INVALID-RATING)
    (asserts! (<= pre-treatment-score u100) ERR-INVALID-RATING)
    (asserts! (<= post-treatment-score u100) ERR-INVALID-RATING)

    (map-set patient-outcomes
      { outcome-id: outcome-id }
      {
        patient-hash: patient-hash,
        practitioner-id: practitioner-id,
        protocol-id: protocol-id,
        treatment-date: block-height,
        pre-treatment-score: pre-treatment-score,
        post-treatment-score: post-treatment-score,
        improvement-percentage: improvement,
        side-effects: side-effects,
        patient-satisfaction: patient-satisfaction,
        follow-up-required: follow-up-required,
        notes: notes,
        recorded-by: tx-sender,
        recorded-at: block-height
      }
    )

    (update-practitioner-metrics practitioner-id protocol-id improvement patient-satisfaction (len side-effects))
    (var-set next-outcome-id (+ outcome-id u1))
    (ok outcome-id)
  )
)

(define-private (update-practitioner-metrics
  (practitioner-id uint)
  (protocol-id uint)
  (improvement uint)
  (satisfaction uint)
  (side-effect-count uint)
)
  (let (
    (current-metrics (default-to
      {
        total-treatments: u0,
        average-improvement: u0,
        satisfaction-average: u0,
        side-effect-rate: u0,
        last-updated: block-height
      }
      (map-get? outcome-metrics { practitioner-id: practitioner-id, protocol-id: protocol-id })
    ))
    (new-total (+ (get total-treatments current-metrics) u1))
  )
    (map-set outcome-metrics
      { practitioner-id: practitioner-id, protocol-id: protocol-id }
      {
        total-treatments: new-total,
        average-improvement: (/ (+ (* (get average-improvement current-metrics) (get total-treatments current-metrics)) improvement) new-total),
        satisfaction-average: (/ (+ (* (get satisfaction-average current-metrics) (get total-treatments current-metrics)) satisfaction) new-total),
        side-effect-rate: (/ (+ (* (get side-effect-rate current-metrics) (get total-treatments current-metrics)) (if (> side-effect-count u0) u100 u0)) new-total),
        last-updated: block-height
      }
    )
  )
)

(define-public (update-outcome-notes (outcome-id uint) (notes (string-ascii 300)))
  (let (
    (outcome (unwrap! (map-get? patient-outcomes { outcome-id: outcome-id }) ERR-OUTCOME-NOT-FOUND))
  )
    (asserts! (is-eq tx-sender (get recorded-by outcome)) ERR-NOT-AUTHORIZED)

    (map-set patient-outcomes
      { outcome-id: outcome-id }
      (merge outcome { notes: notes })
    )
    (ok true)
  )
)
