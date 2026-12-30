variables {
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
}
run "naming" {
  command = plan
  assert {
    condition     = local.name == "${local.caf_prefix}-orders-dev"
    error_message = "Check generated name."
  }
}
run "invalid_idle_timeout_in_minutes" {
  command = plan
  variables { idle_timeout_in_minutes = 31 }
  expect_failures = [var.idle_timeout_in_minutes]
}
run "invalid_ip_version" {
  command = plan
  variables { ip_version = "v4" }
  expect_failures = [var.ip_version]
}
run "invalid_zones" {
  command = plan
  variables { zones = ["4"] }
  expect_failures = [var.zones]
}
