locals {
  tags = {
    owner     = "yassine.khalid"
    project   = "portfolio"
    env       = "sbx"
    managedBy = "terraform"
  }
}

resource "azurerm_resource_group" "test" {
  name     = "rg-portfolio-sbx-frc-001"
  location = "francecentral"
  tags     = local.tags
}