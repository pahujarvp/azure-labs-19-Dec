# Azure Labs (Terraform)

Simple Infrastructure-as-Code (IaC) setup for deploying Azure networking and compute resources using Terraform (`azurerm`).

## Folder Structure

```text
.
├── environment/
│   ├── dev/            # Dev environment configs (main.tf, variables.tf, outputs.tf, terraform.tfvars)
│   ├── test/           # Test environment
│   └── prod/           # Production environment
└── modules/            # Reusable Terraform modules (RG, VNet, Subnet, NIC, VM)
```

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) (`az login`)

## Quick Start

1. **Authenticate with Azure:**
   ```bash
   az login
   ```

2. **Go to the dev environment:**
   ```bash
   cd environment/dev
   ```

3. **Initialize, validate, and preview changes:**
   ```bash
   terraform init
   terraform validate
   terraform plan
   ```

4. **Apply infrastructure:**
   ```bash
   terraform apply
   ```

5. **Destroy resources (when done):**
   ```bash
   terraform destroy
   ```
