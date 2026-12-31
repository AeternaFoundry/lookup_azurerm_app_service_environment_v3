variable "app_service_environment_v3_lookup" {
  description = <<EOT
Map of app_service_environment_v3_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.app_service_environment_v3_lookup : (
        can(regex("^[0-9a-zA-Z][-0-9a-zA-Z]{0,61}[0-9a-zA-Z]$", v.name))
      )
    ])
    error_message = "may only contain alphanumeric characters and dashes up to 63 characters in length, and must start and end in an alphanumeric"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_environment_v3_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_environment_v3_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_environment_v3_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_environment_v3_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

