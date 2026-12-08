# Workload Placement & Target Compute Decision Matrix

This matrix standardizes workload onboarding across the **Workload Management Group** (`DEV`, `TEST`, `PROD` subscriptions) and **Sandbox Management Group** (`Team A`, `Team B` subscriptions) using the compute targets defined in the CI/CD HLD.

## 1. Compute Target Selection

| Target Platform | Best-Fit Workloads | Shared Services Dependencies | Security & Observability Integration |
| :--- | :--- | :--- | :--- |
| **Azure App Services** | Web APIs, customer portals, containerized microservices deployed via Azure Pipelines CD | Azure Artifacts packages, Azure Key Vault secrets | Security Center scanning, Application Insights SDK, Azure Monitor alerts |
| **Virtual Machines** | Legacy enterprise apps, AD-joined workloads, specialized OS/runtime services | AD / Domain Controller Resources Group, Networking Resource Group (VNet/Subnets) | Defender for Servers (Security Center), Log Analytics Workspace VM agent |
| **Azure Power Platform** | Low-code business workflows, rapid internal automation connected to enterprise data | Shared Services AD identity & Azure API connectors | Azure Monitor diagnostics & environment-scoped DLP policies |

## 2. Subscription & Resource Group Mapping

| Stage | Management Group | Subscription | Resource Group | Gate Mechanism |
| :--- | :--- | :--- | :--- | :--- |
| **Experimentation** | Sandbox Management Group | Team A / Team B Subscription | Team Sandbox RG | Management Level Policy |
| **Development** | Workload Management Group | DEV Subscription | DEV Resource Group | Azure Pipelines (PR) |
| **Integration Testing** | Workload Management Group | TEST Subscription | TEST Resource Group | Azure Pipelines (CI) |
| **Staging / Pre-Prod** | Workload Management Group | PROD Subscription | UAT Resource Group | Azure Pipelines (CD) + Acceptance Tests |
| **Production** | Workload Management Group | PROD Subscription | PROD Resource Group | Optional Manual Intervention + Release |
