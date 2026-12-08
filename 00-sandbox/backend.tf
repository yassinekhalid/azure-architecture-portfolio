terraform {
  backend "azurerm" {
    key              = "00-sandbox.tfstate"
    use_azuread_auth = true
  }
}