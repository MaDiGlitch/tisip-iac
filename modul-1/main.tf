  terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.13.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
}
  subscription_id = "7a3c6854-0fe1-42eb-b5b9-800af1e53d70" # Add your subscription ID here (found in Azure Portal) - Or use Windows environment variable AZURE_SUBSCRIPTION_ID / MacOS/Linux environment variable AZURE_SUBSCRIPTION_ID
}


resource "azurerm_resource_group" "rg-sa" {
  name     = "rg-madi-iac-mod1"
  location = "West Europe"
}

resource "azurerm_storage_account" "example" {
  name                     = "stmadiiac1234"
  resource_group_name      = azurerm_resource_group.rg-sa.name
  location                 = azurerm_resource_group.rg-sa.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "staging"
  }
}