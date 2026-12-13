<div align="center">

![Azure Policy](https://img.shields.io/badge/Azure_Policy-Governance-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-1.9+-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![RBAC](https://img.shields.io/badge/Zero_Trust-Least_Privilege_RBAC-10B981?style=for-the-badge)
![Compliance](https://img.shields.io/badge/Compliance-CIS_%2F_ISO27001-F59E0B?style=for-the-badge)

# Enterprise Azure Governance, Policy & Compliance Automation

**Terraform-driven Azure Enterprise-Scale governance blueprint: Management Group hierarchy, Custom Policy Definitions, Policy Initiatives, Least-Privilege RBAC, Tagging Enforcement, and Automated Compliance Reporting.**

</div>

---

## Management Group & Policy Architecture

```mermaid
flowchart TD
    Root["Tenant Root Group"] --> Org["mg-ent-root (Enterprise Root)"]
    Org --> Platform["mg-ent-platform"]
    Org --> LandingZones["mg-ent-landing-zones"]
    Org --> Sandbox["mg-ent-sandbox"]
    Platform --> Identity["mg-ent-identity"]
    Platform --> Management["mg-ent-management"]
    Platform --> Connectivity["mg-ent-connectivity"]
    LandingZones --> Corp["mg-ent-corp (Deny Public IP / Require Tags)"]
    LandingZones --> Online["mg-ent-online (WAF & TLS 1.2 Enforced)"]
```

---

## Repository Structure

```text
azure-governance-policy-compliance/
├── README.md
├── .gitignore
├── providers.tf
├── terraform.tfvars.example
├── management-groups/
│   └── main.tf
├── policy-definitions/
│   ├── require-mandatory-tags.tf
│   └── restrict-vm-skus-and-regions.tf
├── initiatives/
│   └── enterprise-baseline-initiative.tf
├── policy-assignments/
│   └── main.tf
├── rbac/
│   └── custom-roles-and-assignments.tf
└── compliance-reports/
    └── export-policy-compliance.ps1
```

---

## Guardrails Enforced

| Control | Policy Mode | Scope | Purpose |
| :--- | :--- | :--- | :--- |
| **Mandatory Cost & Owner Tags** | `Deny` / `Modify` | Landing Zones | FinOps chargeback & ownership accountability |
| **Allowed Azure Regions** | `Deny` | Enterprise Root | Data residency compliance (e.g., Central/South India) |
| **Allowed VM SKU Families** | `Deny` | Sandbox & Non-Prod | Prevent runaway high-cost GPU/M-series provisioning |
| **Deny Public IP on Corp VMs** | `Deny` | Corp Landing Zone | Enforce private-only ingress via Hub Firewall / AppGW |
| **Enforce Storage HTTPS & TLS 1.2** | `Deny` | Enterprise Root | Eliminate unencrypted data-in-transit |

---

## Quick Start

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform validate
terraform plan -out=governance.tfplan

# Export live Azure Policy compliance state
pwsh ./compliance-reports/export-policy-compliance.ps1 -ManagementGroupId "mg-ent-root"
```
