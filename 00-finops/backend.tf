terraform {
  backend "azurerm" {
    key              = "00-finops.tfstate"
    use_azuread_auth = true
  }
} 