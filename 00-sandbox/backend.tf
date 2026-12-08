terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-prd-frc-001"
    storage_account_name = "sttfstatec78cdd"
    container_name       = "tfstate"
    key                  = "00-sandbox.tfstate"
    use_azuread_auth     = true # Entra ID, aucune clé de compte
    # En local : ARM_USE_CLI=true
    # En CI (11/12) : ARM_USE_OIDC=true, ARM_CLIENT_ID, ARM_TENANT_ID
  }
}