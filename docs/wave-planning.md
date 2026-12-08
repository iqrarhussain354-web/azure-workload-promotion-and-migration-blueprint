# Enterprise Migration & Onboarding Wave Plan

## Wave Breakdown

| Wave | Scope (from HLD) | Entry Criteria | Exit Criteria |
| :--- | :--- | :--- | :--- |
| **Wave 0: Platform Foundation** | Root MG, Management Level Policy, Shared Services MG (Network, DevOps Tools, AD/DC), Security MG (Security Center) | Tenant root permissions & subscription IDs approved | Policies enforced; Key Vault, Azure Artifacts, and Log Analytics Workspace online |
| **Wave 1: Sandbox Pilot** | Sandbox MG (`Team A Subscription`, `Team B Subscription`) | Wave 0 complete | Pilot workloads validated against App Services, VMs, and Power Platform patterns |
| **Wave 2: Non-Prod CI/CD** | Workload MG (`DEV Subscription` -> `DEV RG`, `TEST Subscription` -> `TEST RG`) | PR & CI Azure Pipelines active | Automated lint, security scanning, unit & integration tests passing |
| **Wave 3: Staging & UAT** | `PROD Subscription` -> `UAT Resource Group` (`Staging` deployment target) | CI build artifacts published | Staging deployment & automated Acceptance Tests green in Azure Monitor |
| **Wave 4: Production Cutover** | `PROD Subscription` -> `PROD Resource Group` (`Production` deployment target) | Optional Manual Intervention approval signed off | Production live; Application Insights & Operator telemetry green with zero Sev-1 alerts |
