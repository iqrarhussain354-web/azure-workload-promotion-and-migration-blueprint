# Cutover Runbook: Staging to Production Release

## 1. Purpose
Standard operating procedure for promoting verified build artifacts from **Staging** (`UAT Resource Group`) to **Production** (`PROD Resource Group`) via **Azure Pipelines (CD)**.

## 2. Pre-Cutover Verification
1. Confirm the CI pipeline (`Azure Pipelines (CI)`) completed without errors and published the release artifact.
2. Confirm `Azure Pipelines (CD)` deployed cleanly to **Staging** (`Azure App Services`, `Virtual Machines`, `Azure Power Platform`).
3. Verify all **Acceptance Tests** passed with zero regressions.
4. Check **Azure Monitor**, **Application Insights**, and **Log Analytics Workspace** for Staging anomalies.

## 3. Cutover Execution
1. Review the **Manual Intervention (Optional)** approval prompt in Azure Pipelines (CD).
2. Confirm change window and Operator readiness.
3. Approve the **Release** stage targeting the **Production** environment (`PROD Subscription` -> `PROD Resource Group`).
4. Run `python scripts/verify-cutover-health.py --endpoints <PROD_HEALTH_URL>` immediately after deployment completes.

## 4. Rollback Procedure
1. If **Application Insights** failure rate or **Azure Monitor** latency breaches threshold, trigger **Operator** alert feedback.
2. Redeploy the last known-good artifact from **Azure Pipelines (CD)** artifact history.
3. Log incident root cause in **Log Analytics Workspace** and route remediation action items back to **Developer** via **Repositories**.
