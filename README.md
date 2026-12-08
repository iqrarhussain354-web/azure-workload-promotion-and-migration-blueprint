<div align="center">

# Azure Workload Promotion & Migration Blueprint

[![Azure Architecture](https://img.shields.io/badge/Azure-Workload_Blueprint-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://learn.microsoft.com/azure/cloud-adoption-framework/)
[![Environment Promotion](https://img.shields.io/badge/Promotion-DEV_TEST_UAT_PROD-10B981?style=for-the-badge)](#promotion-flow)
[![Runbooks](https://img.shields.io/badge/Operations-Cutover_Runbooks-8B5CF6?style=for-the-badge)](runbooks/staging-to-prod-cutover.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](LICENSE)

**Enterprise decision matrices, migration wave plans, pre/during/post checklists, Staging-to-Production cutover runbooks, and readiness validation scripts aligned to the Azure Landing Zone & CI/CD HLD.**

</div>

---

## Promotion Flow

```mermaid
flowchart LR
    Sandbox["Sandbox MG<br/>Team A & Team B Subscriptions"] --> Dev["DEV Subscription<br/>DEV Resource Group"]
    Dev --> Test["TEST Subscription<br/>TEST Resource Group"]
    Test --> UAT["PROD Subscription<br/>UAT / Staging Resource Group"]
    UAT -->|"Acceptance Tests & Optional Manual Gate"| Prod["PROD Subscription<br/>PROD Resource Group"]
    Shared["Shared Services MG<br/>Networking | DevOps Tools | AD/DC"] --> Dev
    Shared --> UAT
    Shared --> Prod
    Sec["Security MG<br/>Security Center"] --> Prod
```

---

## Repository Structure

```text
azure-workload-promotion-and-migration-blueprint/
├── LICENSE
├── README.md
├── .gitignore
├── docs/
│   ├── workload-decision-matrix.md       # Target compute matrix: App Services vs VMs vs Power Platform
│   └── wave-planning.md                  # Phased onboarding from Foundation & Sandbox to PROD
├── checklists/
│   └── pre-during-post-migration.md      # Gate checklists across PR, CI, Staging, and Production
├── runbooks/
│   └── staging-to-prod-cutover.md        # Step-by-step CD release & optional manual intervention runbook
└── scripts/
    ├── validate-landing-zone-readiness.ps1   # Verifies Management Groups, Policy, Key Vault & Network RG
    └── verify-cutover-health.py              # Validates Staging & Production HTTP/telemetry readiness
```

---

## Quick Start

```powershell
# 1. Verify Azure Landing Zone prerequisites before Wave onboarding
./scripts/validate-landing-zone-readiness.ps1 -Environment "UAT"

# 2. Validate workload endpoint health after Staging or Production cutover
python ./scripts/verify-cutover-health.py --endpoints "https://staging.example.internal/health"
```
