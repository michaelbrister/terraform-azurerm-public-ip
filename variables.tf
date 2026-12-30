variable "workload" {
  description = "Short workload or application name used in CAF naming (pip-<workload>-<environment>[-<location_short>][-<instance>])."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.workload))) && !strcontains(var.workload, "--")
    error_message = "workload must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "environment" {
  description = "Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.environment))) && !strcontains(var.environment, "--")
    error_message = "environment must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "location_short" {
  description = "Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter."
  type        = string
  default     = null

  validation {
    condition     = var.location_short == null ? true : can(regex("^[a-z0-9]{2,8}$", lower(var.location_short)))
    error_message = "location_short must be 2 to 8 alphanumeric characters (e.g., eus, eus2, weu)."
  }
}

variable "instance" {
  description = "Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01)."
  type        = string
  default     = null

  validation {
    condition     = var.instance == null ? true : can(regex("^[a-z0-9]{1,6}$", lower(var.instance)))
    error_message = "instance must be 1 to 6 alphanumeric characters (e.g., 001)."
  }
}

variable "name_override" {
  description = "Explicit resource name. Retain the pip- prefix."
  type        = string
  default     = null
  validation {
    condition     = length(var.name_override == null ? local.generated_name : var.name_override) <= 60 && can(regex("^pip-[a-z0-9]+(-[a-z0-9]+)*$", var.name_override == null ? local.generated_name : lower(var.name_override)))
    error_message = "Use a pip- name of at most 60 characters with alphanumeric segments and single hyphens."
  }
}

variable "resource_group_name" {
  description = "Existing resource group that owns the resource."
  type        = string
  nullable    = false
}

variable "location" {
  description = "Azure region for the resource."
  type        = string
  nullable    = false
}

variable "enable_default_tags" {
  description = "When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Map of resource tags to apply to the resources. Overrides default tags on matching keys."
  type        = map(string)
  default     = {}
}

variable "monitoring" {
  description = "Optional metric rules scoped to this resource. Per-rule action groups override the shared list."
  type = object({
    activity_alerts = optional(map(object({
      enabled          = optional(bool, true)
      operation_name   = string
      status           = optional(string)
      action_group_ids = optional(list(string))
    })), {})
    diagnostics      = optional(object({ workspace_id = string }))
    enabled          = optional(bool, true)
    instance         = optional(string)
    action_group_ids = optional(list(string), [])
    alerts = optional(map(object({
      metric_name    = string
      aggregation    = optional(string, "Average")
      operator       = optional(string, "GreaterThanOrEqual")
      threshold      = optional(number)
      severity_alias = optional(string)
      dynamic_threshold = optional(object({
        alert_sensitivity        = optional(string, "Medium")
        evaluation_total_count   = optional(number, 4)
        evaluation_failure_count = optional(number, 4)
        ignore_data_before       = optional(string)
      }))
      severity           = optional(number, 2)
      enabled            = optional(bool, true)
      description        = optional(string)
      frequency          = optional(string, "PT1M")
      window_size        = optional(string, "PT5M")
      runbook_url        = optional(string)
      webhook_properties = optional(map(string), {})
      dimensions         = optional(map(object({ operator = optional(string, "Include"), values = list(string) })), {})
      action_group_ids   = optional(list(string))
    })), {})
  })
  default  = {}
  nullable = false
  validation {
    condition     = alltrue([for alert in values(var.monitoring.alerts) : (alert.threshold == null) != (alert.dynamic_threshold == null)])
    error_message = "Each alert requires either threshold or dynamic_threshold."
  }
}

variable "zones" {
  description = "Availability zones supported by the selected region. Omit for the platform default."
  type        = set(string)
  default     = null
  validation {
    condition     = var.zones == null ? true : length(var.zones) > 0 && alltrue([for z in var.zones : contains(["1", "2", "3"], z)])
    error_message = "Supply one or more zones from 1, 2 and 3."
  }
}

variable "idle_timeout_in_minutes" {
  description = "TCP idle timeout in minutes."
  type        = number
  default     = 4
  nullable    = false
  validation {
    condition     = floor(var.idle_timeout_in_minutes) == var.idle_timeout_in_minutes && var.idle_timeout_in_minutes >= 4 && var.idle_timeout_in_minutes <= 30
    error_message = "Use a whole number of minutes between 4 and 30."
  }
}

variable "ip_version" {
  description = "IP address family."
  type        = string
  default     = "IPv4"
  nullable    = false
  validation {
    condition     = contains(["IPv4", "IPv6"], var.ip_version)
    error_message = "Use IPv4 or IPv6."
  }
}

variable "domain_name_label" {
  description = "Optional unique regional DNS label."
  type        = string
  default     = null
  validation {
    condition     = var.domain_name_label == null ? true : can(regex("^[a-z][a-z0-9-]{1,61}[a-z0-9]$", var.domain_name_label))
    error_message = "Use a lowercase DNS label of 3-63 characters."
  }
}
