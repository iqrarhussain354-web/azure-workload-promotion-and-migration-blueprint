# Pre / During / Post-Migration Checklists

## Pre-Migration Checklist
- [ ] Root Management Group and Management Level Policy verified across all child Management Groups (`Workload`, `Sandbox`, `Shared Services`, `Security`).
- [ ] `Networking Resource Group` and `AD / Domain Controller Resources Group` connectivity verified for target VMs and App Services.
- [ ] `Azure Key Vault` secrets provisioned and accessible to `Azure Pipelines (CI)`.
- [ ] `Azure Artifacts` feed permissions verified for `PR` and `CI` stages.
- [ ] `Security Center` and `Log Analytics Workspace` diagnostic sinks active.

## During-Migration Checklist
- [ ] `Azure Pipelines (PR)` passes Code Analysis (Lint, Security Scanning), Restore, Build, Unit Tests, and PR Review.
- [ ] `Azure Pipelines (CI)` retrieves secrets from Key Vault, completes Integration Tests, and publishes immutable build artifacts.
- [ ] `Azure Pipelines (CD)` downloads artifacts and deploys to `Staging` (`Azure App Services`, `Virtual Machines`, `Azure Power Platform`).
- [ ] Automated Acceptance Tests pass in `Staging` (`UAT Resource Group`).
- [ ] Optional `Manual Intervention` gate approved by Release Manager & Operator.

## Post-Migration Checklist
- [ ] `Production` workloads (`PROD Resource Group`) verified via `Azure Monitor` and `Application Insights`.
- [ ] `Log Analytics Workspace` receiving structured logs from all Production tiers.
- [ ] `Operator` confirms steady-state SLA and routes optimization feedback back to `Developer`.
- [ ] Post-cutover health script (`verify-cutover-health.py`) exits `0`.
