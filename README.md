# Azure public IP

Allocates a regional Standard static public IP. Use separate IPv4 addresses for NAT Gateway and Bastion. Select zones compatible with the consuming resource. No inbound rules or associations are created here.

See [basic](examples/basic) and [complete](examples/complete) for examples. Replace sample resource IDs and address ranges before use.

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values.

```hcl
module "public_ip" {
  source              = "../tf-module-azurerm-public-ip"
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
}
```

## Development

Terraform downloads these monitoring modules from GitHub at v0.1.0 during initialization.

- `tf-module-azurerm-monitor-activity-log-alert`
- `tf-module-azurerm-monitor-diagnostic-setting`
- `tf-module-azurerm-monitor-metric-alert`

Run `make test` for offline checks, `make test-integration` for mocked provider plans and example validation, and `make check` for formatting, validation, TFLint, Trivy, documentation and tests. Refresh documentation with `make docs`. No live deployment is required.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_activity_alert"></a> [activity\_alert](#module\_activity\_alert) | git::https://github.com/michaelbrister/tf-module-azurerm-monitor-activity-log-alert.git | v0.1.0 |
| <a name="module_diagnostics"></a> [diagnostics](#module\_diagnostics) | git::https://github.com/michaelbrister/tf-module-azurerm-monitor-diagnostic-setting.git | v0.1.0 |
| <a name="module_monitor_metric_alert"></a> [monitor\_metric\_alert](#module\_monitor\_metric\_alert) | git::https://github.com/michaelbrister/tf-module-azurerm-monitor-metric-alert.git | v0.1.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_public_ip.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_domain_name_label"></a> [domain\_name\_label](#input\_domain\_name\_label) | Optional unique regional DNS label. | `string` | `null` | no |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags. | `bool` | `true` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_idle_timeout_in_minutes"></a> [idle\_timeout\_in\_minutes](#input\_idle\_timeout\_in\_minutes) | TCP idle timeout in minutes. | `number` | `4` | no |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_ip_version"></a> [ip\_version](#input\_ip\_version) | IP address family. | `string` | `"IPv4"` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region for the resource. | `string` | n/a | yes |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_monitoring"></a> [monitoring](#input\_monitoring) | Optional metric rules scoped to this resource. Per-rule action groups override the shared list. | <pre>object({<br/>    activity_alerts = optional(map(object({<br/>      enabled          = optional(bool, true)<br/>      operation_name   = string<br/>      status           = optional(string)<br/>      action_group_ids = optional(list(string))<br/>    })), {})<br/>    diagnostics      = optional(object({ workspace_id = string }))<br/>    enabled          = optional(bool, true)<br/>    instance         = optional(string)<br/>    action_group_ids = optional(list(string), [])<br/>    alerts = optional(map(object({<br/>      metric_name    = string<br/>      aggregation    = optional(string, "Average")<br/>      operator       = optional(string, "GreaterThanOrEqual")<br/>      threshold      = optional(number)<br/>      severity_alias = optional(string)<br/>      dynamic_threshold = optional(object({<br/>        alert_sensitivity        = optional(string, "Medium")<br/>        evaluation_total_count   = optional(number, 4)<br/>        evaluation_failure_count = optional(number, 4)<br/>        ignore_data_before       = optional(string)<br/>      }))<br/>      severity           = optional(number, 2)<br/>      enabled            = optional(bool, true)<br/>      description        = optional(string)<br/>      frequency          = optional(string, "PT1M")<br/>      window_size        = optional(string, "PT5M")<br/>      runbook_url        = optional(string)<br/>      webhook_properties = optional(map(string), {})<br/>      dimensions         = optional(map(object({ operator = optional(string, "Include"), values = list(string) })), {})<br/>      action_group_ids   = optional(list(string))<br/>    })), {})<br/>  })</pre> | `{}` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Explicit resource name. Retain the pip- prefix. | `string` | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Existing resource group that owns the resource. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of resource tags to apply to the resources. Overrides default tags on matching keys. | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (pip-<workload>-<environment>[-<location\_short>][-<instance>]). | `string` | n/a | yes |
| <a name="input_zones"></a> [zones](#input\_zones) | Availability zones supported by the selected region. Omit for the platform default. | `set(string)` | `null` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_activity_alert_ids"></a> [activity\_alert\_ids](#output\_activity\_alert\_ids) | Activity alert ids. |
| <a name="output_diagnostic_setting_id"></a> [diagnostic\_setting\_id](#output\_diagnostic\_setting\_id) | Diagnostic setting id. |
| <a name="output_fqdn"></a> [fqdn](#output\_fqdn) | Fqdn. |
| <a name="output_id"></a> [id](#output\_id) | Id. |
| <a name="output_ip_address"></a> [ip\_address](#output\_ip\_address) | Ip address. |
| <a name="output_monitor_metric_alert_ids"></a> [monitor\_metric\_alert\_ids](#output\_monitor\_metric\_alert\_ids) | Monitor metric alert ids. |
| <a name="output_name"></a> [name](#output\_name) | Name. |
<!-- END_TF_DOCS -->