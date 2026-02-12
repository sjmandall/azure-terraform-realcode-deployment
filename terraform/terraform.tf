terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.59.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "c6a56ff8-8517-444e-ac44-1a9b1437ebe3"
}
    



resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}
