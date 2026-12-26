terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "nextops-state"
    storage_account_name = "statenextops211226"
    container_name       = "nextops-state"
    key                  = "dev.terraform.tfstate"
  }
}
provider "azurerm" {
  features {
  }
}
