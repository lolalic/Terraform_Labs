terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.16.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "421e3edb-29fc-45eb-9b4d-20525c4bb085"
}

# Resource Group
resource "azurerm_resource_group" "example" {
  name  = var.resource_group_name
  location = var.location
}

output "workspace_name" {
  value = terraform.workspace
}
