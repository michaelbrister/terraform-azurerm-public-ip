output "id" {
  description = "Id."
  value       = azurerm_public_ip.this.id
}

output "name" {
  description = "Name."
  value       = azurerm_public_ip.this.name
}

output "ip_address" {
  description = "Ip address."
  value       = azurerm_public_ip.this.ip_address
}

output "fqdn" {
  description = "Fqdn."
  value       = azurerm_public_ip.this.fqdn
}

output "monitor_metric_alert_ids" {
  description = "Monitor metric alert ids."
  value       = { for k, v in module.monitor_metric_alert : k => v.id }
}

output "diagnostic_setting_id" {
  description = "Diagnostic setting id."
  value       = one(module.diagnostics[*].id)
}

output "activity_alert_ids" {
  description = "Activity alert ids."
  value       = { for k, v in module.activity_alert : k => v.id }
}
