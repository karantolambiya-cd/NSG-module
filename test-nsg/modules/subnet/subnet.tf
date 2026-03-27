resource "azurerm_subnet" "example" {
  name                 = var.subnet_name
  resource_group_name  = var.rg_name
  virtual_network_name = var.vnet_name
  address_prefixes     = var.address_prefixes

  dynamic "delegation" {
    for_each = var.enable_delegation ? [1] : []
    content {
      name = "delegation"

      service_delegation {
        name    = var.delegation_name
        actions = var.delegation_actions
      }
    }
  }
}

