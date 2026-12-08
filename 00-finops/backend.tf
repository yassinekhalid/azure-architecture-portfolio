terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-prd-frc-001"
    storage_account_name = "sttfstatec78cdd"   
    container_name       = "tfstate"
    key                  = "00-finops.tfstate"
    use_azuread_auth     = true
  }
}