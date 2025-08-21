# Acupuncture and Traditional Medicine Services System

A comprehensive blockchain-based system for managing acupuncture and traditional medicine practices, built on the Stacks blockchain using Clarity smart contracts.

## Overview

This system provides a decentralized platform for managing various aspects of traditional medicine practices, including practitioner licensing, treatment protocols, patient outcomes, pricing transparency, and research collaboration.

## System Architecture

The system consists of five interconnected smart contracts:

### 1. Practitioner Management Contract (`practitioner-management.clar`)
- Manages practitioner registration and licensing
- Tracks continuing education credits and requirements
- Handles license renewals and status updates
- Maintains practitioner specializations and certifications

### 2. Treatment Protocol Contract (`treatment-protocol.clar`)
- Stores standardized treatment protocols
- Manages protocol versions and updates
- Tracks protocol effectiveness metrics
- Enables protocol sharing and collaboration

### 3. Patient Outcome Contract (`patient-outcome.clar`)
- Records treatment outcomes and patient progress
- Maintains privacy-compliant patient data
- Tracks treatment effectiveness across practitioners
- Supports outcome-based research initiatives

### 4. Pricing and Insurance Contract (`pricing-insurance.clar`)
- Manages transparent pricing structures
- Handles insurance coverage verification
- Processes payment coordination
- Tracks billing and reimbursement data

### 5. Research Collaboration Contract (`research-collaboration.clar`)
- Facilitates research project management
- Enables data sharing for evidence-based practice
- Manages research participant consent
- Tracks research outcomes and publications

## Key Features

- **Decentralized Licensing**: Blockchain-based practitioner credential verification
- **Privacy-First**: Patient data protection with selective disclosure
- **Transparent Pricing**: Open pricing models with insurance integration
- **Evidence-Based**: Research collaboration and outcome tracking
- **Interoperable**: Integration capabilities with conventional medical systems

## Data Types

### Practitioner
- Principal address
- License number and status
- Specializations and certifications
- Continuing education credits
- Practice location and contact info

### Treatment Protocol
- Protocol ID and version
- Treatment type and methodology
- Expected outcomes and duration
- Required practitioner qualifications
- Evidence level and research backing

### Patient Outcome
- Treatment session ID
- Outcome measurements
- Progress indicators
- Side effects or complications
- Patient satisfaction scores

### Insurance Coverage
- Coverage type and limits
- Approved treatment codes
- Reimbursement rates
- Prior authorization requirements

### Research Project
- Project ID and title
- Research objectives
- Participant criteria
- Data collection protocols
- Publication status

## Security Features

- Multi-signature requirements for sensitive operations
- Role-based access control
- Data encryption for patient information
- Audit trails for all transactions
- Compliance with healthcare regulations

## Getting Started

1. Install dependencies: `npm install`
2. Run tests: `npm test`
3. Deploy contracts: `clarinet deploy`
4. Initialize system data: Run initialization scripts

## Testing

The system includes comprehensive tests using Vitest:
- Unit tests for each contract function
- Integration tests for cross-contract interactions
- Edge case and error condition testing
- Performance and gas optimization tests

## Compliance

This system is designed to comply with:
- HIPAA privacy requirements
- State licensing regulations
- Insurance industry standards
- Research ethics guidelines

## Contributing

Please read the PR-DETAILS.md file for contribution guidelines and development standards.
