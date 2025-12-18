terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.50.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-devops"
    storage_account_name = "remotebackendaku"
    container_name       = "devtfstate"
    key                  = "terraform.tfstate"
  }
}


provider "azurerm" {
  features {}
  subscription_id = "4c91543a-000f-469d-90f0-4521dca345a9"
}