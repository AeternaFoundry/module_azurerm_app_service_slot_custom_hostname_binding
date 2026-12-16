variable "app_service_slot_custom_hostname_bindings" {
  description = <<EOT
Map of app_service_slot_custom_hostname_bindings, attributes below
Required:
    - app_service_slot_id
    - hostname
Optional:
    - ssl_state
    - thumbprint
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    app_service_slot_id = string
    hostname            = string
    ssl_state           = optional(string)
    thumbprint          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.app_service_slot_custom_hostname_bindings : (
        can(regex("^(/[^/]+/[^/]+)+$", v.app_service_slot_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_slot_custom_hostname_bindings : (
        v.ssl_state == null || (contains(["IpBasedEnabled", "SniEnabled"], v.ssl_state))
      )
    ])
    error_message = "must be one of: \"IpBasedEnabled\", \"SniEnabled\""
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_slot_custom_hostname_bindings : (
        v.thumbprint == null || (length(v.thumbprint) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

