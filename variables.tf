variable "spring_cloud_api_portals" {
  description = <<EOT
Map of spring_cloud_api_portals, attributes below
Required:
    - name
    - spring_cloud_service_id
Optional:
    - api_try_out_enabled
    - gateway_ids
    - https_only_enabled
    - instance_count
    - public_network_access_enabled
    - sso (block):
        - client_id (optional)
        - client_secret (optional)
        - issuer_uri (optional)
        - scope (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                          = string
    spring_cloud_service_id       = string
    api_try_out_enabled           = optional(bool)
    gateway_ids                   = optional(set(string))
    https_only_enabled            = optional(bool)
    instance_count                = optional(number)
    public_network_access_enabled = optional(bool)
    sso = optional(object({
      client_id     = optional(string)
      client_secret = optional(string)
      issuer_uri    = optional(string)
      scope         = optional(set(string))
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_api_portals : (
        contains(["default"], v.name)
      )
    ])
    error_message = "must be one of: \"default\""
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_api_portals : (
        can(regex("^(/[^/]+/[^/]+)+$", v.spring_cloud_service_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_api_portals : (
        v.gateway_ids == null || (alltrue([for x in v.gateway_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_api_portals : (
        v.instance_count == null || (v.instance_count >= 1 && v.instance_count <= 500)
      )
    ])
    error_message = "must be between 1 and 500"
  }
}

