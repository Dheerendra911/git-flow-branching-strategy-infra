terraform {
  required_version = ">= 1.5.0"

  backend "azurerm" {
     use_azuread_auth      = true
    container_name = "patelcont"
    storage_account_name = "patelstg22"
    key= "terraform.tfstate"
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
