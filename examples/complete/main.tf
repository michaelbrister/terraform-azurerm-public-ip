provider "azurerm" {
  features {}
}

module "example" {
  source              = "../.."
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
  zones               = ["1", "2", "3"]
  domain_name_label   = "orders-dev-example"
  monitoring          = { alerts = { traffic = { metric_name = "VipAvailability", aggregation = "Average", operator = "LessThan", threshold = 90 } } }
}
