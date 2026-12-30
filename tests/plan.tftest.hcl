mock_provider "azurerm" {}
variables {
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
}
run "defaults" {
  command = plan
  assert {
    condition     = azurerm_public_ip.this.allocation_method == "Static" && azurerm_public_ip.this.sku == "Standard" && azurerm_public_ip.this.ip_version == "IPv4"
    error_message = "Unexpected defaults configuration."
  }
}
run "complete" {
  command = plan
  variables {
    zones             = ["1", "2", "3"]
    domain_name_label = "orders-dev-example"
    monitoring        = { alerts = { traffic = { metric_name = "VipAvailability", aggregation = "Average", operator = "LessThan", threshold = 90 } } }
  }
  assert {
    condition     = length(azurerm_public_ip.this.zones) == 3 && contains(keys(output.monitor_metric_alert_ids), "traffic")
    error_message = "Unexpected complete configuration."
  }
}
