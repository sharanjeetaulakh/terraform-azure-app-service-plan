# 🚀 Terraform Azure App Service Plan

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-844FBA?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Infrastructure-Automation-00A98F?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Environment-Dev%20%7C%20QA-2EA44F?style=for-the-badge" />
</p>

A reusable Terraform module to provision and manage **Azure App Service Plans** on Microsoft Azure using Infrastructure as Code (IaC).

This repository provides a modular and scalable approach to creating Azure App Service Plans. It supports multiple service plans through Terraform `for_each`, configurable operating systems, and pricing tiers.

The module can be integrated into any Azure infrastructure project through its GitHub repository source.

---

## ✨ Features

- ♻️ Reusable Terraform module for Azure App Service Plans.
- 🔄 Supports multiple App Service Plans using `for_each`.
- 🐧 Supports Linux and Windows operating systems.
- 💰 Configurable App Service Plan SKU and pricing tiers.
- 🌍 Environment-based module structure (Dev and QA).
- 🔗 GitHub-based module integration.
- ⚙️ Input variables for flexible configuration.
- 📤 Terraform outputs for resource identification.
- 🚀 Infrastructure automation using Terraform.

## 📁 Repository Structure

```text
terraform-azure-app-service-plan/
│
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── variable.tf
│   │   └── output.tf
│   │
│   └── qa/
│
├── modules/
│   ├── main.tf
│   ├── variable.tf
│   └── output.tf
│
└── README.md
```

## 🛠️ Prerequisites

| Technology | Purpose |
|---|---|
| Terraform CLI | Infrastructure provisioning |
| Microsoft Azure | Cloud platform |
| Azure CLI | Azure authentication |
| Git | Version control |
| Azure Subscription | Resource deployment |

## ☁️ Azure Resource

<details>
<summary><b>Azure App Service Plan</b></summary>

An Azure App Service Plan defines the compute resources, operating system, and pricing tier used by Azure App Services.

</details>

### Supported Configuration

| Parameter | Description |
|---|---|
| `name` | App Service Plan name |
| `resource_group_name` | Existing Azure Resource Group |
| `location` | Azure region |
| `os_type` | Linux or Windows |
| `sku_name` | Pricing tier (B1, S1, P1v3, etc.) |

## 🔗 Module Integration

Integrate this reusable module into your main Terraform infrastructure project using its GitHub repository source.

### Module Reference

```hcl
module "serviceplan" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-app-service-plan.git"

  depends_on = [module.rg]

  plan_services = var.plan_services
}
```

## 📝 Input Variables

| Variable | Type | Description |
|---|---|---|
| `plan_services` | `any` | Configuration for Azure App Service Plans |

### Example Configuration

Define the following configuration in your main project's environment-specific `.tfvars` file.

**Example: `dev.tfvars`**

```hcl
plan_services = {
  plan01 = {
    name                = "asp-nextops-dev-01"
    resource_group_name = "rg-nextops-dev-001"
    location            = "Central India"
    os_type             = "Linux"
    sku_name            = "B1"
  }
}
```

## 📤 Outputs

| Output | Description |
|---|---|
| `service_plan_id` | ID of the created Azure App Service Plan (`plan01`) |

## 🚀 Deployment

All Terraform operations are managed from the **main infrastructure project's root directory**.

Environment-specific `.tfvars` files are maintained in the main project.

### 1️⃣ Initialize Terraform

```bash
terraform init
```

### 2️⃣ Validate Configuration

```bash
terraform validate
```

### 3️⃣ Review Infrastructure Changes

```bash
terraform plan -var-file="dev.tfvars"
```

### 4️⃣ Deploy Infrastructure

```bash
terraform apply -var-file="dev.tfvars"
```

### 5️⃣ Destroy Infrastructure

```bash
terraform destroy -var-file="dev.tfvars"
```

> **Note:** No separate deployment is required from this module repository when integrated into a main Terraform project.

## 🌍 Environment Management

The module repository includes environment-based organization:

- 🟢 **Dev:** Development infrastructure configuration.
- 🟡 **QA:** Quality Assurance infrastructure configuration.

Environment-specific resource values are supplied by the main project's `.tfvars` files.

## 💻 Technologies Used

<p>
  <img src="https://img.shields.io/badge/Terraform-844FBA?style=flat-square&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft%20Azure-0078D4?style=flat-square&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white" />
  <img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" />
  <img src="https://img.shields.io/badge/IaC-Infrastructure%20as%20Code-00A98F?style=flat-square" />
</p>

## 👩‍💻 Author

**Sharanjeet Kaur**

GitHub: [@sharanjeetaulakh](https://github.com/sharanjeetaulakh)

---

<p align="center">
  <b>⭐ If you find this repository useful, consider giving it a star!</b>
  <br/>
 
</p>