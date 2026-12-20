terraform {
  required_version = ">= 1.5.0"

  backend "azurerm" {
    container_name        = "patelcont"
    storage_account_name  = "patelstg22"
    key                   = "prod.tfstate"
    use_azuread_auth      = true
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
}
