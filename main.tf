resource "azurerm_public_ip" "this" {
  name                    = local.name
  resource_group_name     = var.resource_group_name
  location                = var.location
  tags                    = local.tags
  allocation_method       = "Static"
  sku                     = "Standard"
  ip_version              = var.ip_version
  zones                   = var.zones
  domain_name_label       = var.domain_name_label
  idle_timeout_in_minutes = var.idle_timeout_in_minutes
}
