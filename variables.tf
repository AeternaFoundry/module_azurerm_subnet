variable "subnets" {
  description = <<EOT
Map of subnets, attributes below
Required:
    - name
    - resource_group_name
    - virtual_network_name
Optional:
    - address_prefixes
    - default_outbound_access_enabled
    - network_security_group_id_wo
    - network_security_group_id_wo_version
    - private_endpoint_network_policies
    - private_link_service_network_policies_enabled
    - route_table_id_wo
    - route_table_id_wo_version
    - service_endpoint_policy_ids
    - sharing_scope
    - delegation (block):
        - name (required)
        - service_delegation (required, block):
            - actions (optional)
            - name (required)
    - ip_address_pool (block):
        - id (required)
        - number_of_ip_addresses (required)
    - service_endpoint (block):
        - network_identifier (optional)
        - service (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                                          = string
    resource_group_name                           = string
    virtual_network_name                          = string
    address_prefixes                              = optional(list(string))
    default_outbound_access_enabled               = optional(bool)
    network_security_group_id_wo                  = optional(string)
    network_security_group_id_wo_version          = optional(number)
    private_endpoint_network_policies             = optional(string)
    private_link_service_network_policies_enabled = optional(bool)
    route_table_id_wo                             = optional(string)
    route_table_id_wo_version                     = optional(number)
    service_endpoint_policy_ids                   = optional(set(string))
    sharing_scope                                 = optional(string)
    delegation = optional(list(object({
      name = string
      service_delegation = object({
        actions = optional(set(string))
        name    = string
      })
    })))
    ip_address_pool = optional(object({
      id                     = string
      number_of_ip_addresses = string
    }))
    service_endpoint = optional(list(object({
      network_identifier = optional(string)
      service            = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.address_prefixes == null || (alltrue([for x in v.address_prefixes : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.service_endpoint == null || alltrue([for item in v.service_endpoint : (contains(["Microsoft.AzureActiveDirectory", "Microsoft.AzureCosmosDB", "Microsoft.CognitiveServices", "Microsoft.ContainerRegistry", "Microsoft.EventHub", "Microsoft.KeyVault", "Microsoft.ServiceBus", "Microsoft.Sql", "Microsoft.Storage", "Microsoft.Storage.Global", "Microsoft.Web"], item.service))])
      )
    ])
    error_message = "must be one of: \"Microsoft.AzureActiveDirectory\", \"Microsoft.AzureCosmosDB\", \"Microsoft.CognitiveServices\", \"Microsoft.ContainerRegistry\", \"Microsoft.EventHub\", \"Microsoft.KeyVault\", \"Microsoft.ServiceBus\", \"Microsoft.Sql\", \"Microsoft.Storage\", \"Microsoft.Storage.Global\", \"Microsoft.Web\""
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.service_endpoint == null || alltrue([for item in v.service_endpoint : (item.network_identifier == null || (can(regex("^(/[^/]+/[^/]+)+$", item.network_identifier))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.service_endpoint_policy_ids == null || (alltrue([for x in v.service_endpoint_policy_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.sharing_scope == null || (contains(["Tenant"], v.sharing_scope))
      )
    ])
    error_message = "must be one of: \"Tenant\""
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.delegation == null || alltrue([for item in v.delegation : (item.service_delegation.actions == null || (alltrue([for x in item.service_delegation.actions : contains(["Microsoft.Network/networkinterfaces/*", "Microsoft.Network/publicIPAddresses/join/action", "Microsoft.Network/publicIPAddresses/read", "Microsoft.Network/virtualNetworks/read", "Microsoft.Network/virtualNetworks/subnets/action", "Microsoft.Network/virtualNetworks/subnets/join/action", "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action", "Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action"], x)])))])
      )
    ])
    error_message = "must be one of: \"Microsoft.Network/networkinterfaces/*\", \"Microsoft.Network/publicIPAddresses/join/action\", \"Microsoft.Network/publicIPAddresses/read\", \"Microsoft.Network/virtualNetworks/read\", \"Microsoft.Network/virtualNetworks/subnets/action\", \"Microsoft.Network/virtualNetworks/subnets/join/action\", \"Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action\", \"Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action\""
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.ip_address_pool == null || (can(regex("^(/[^/]+/[^/]+)+$", v.ip_address_pool.id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.ip_address_pool == null || (can(regex("^[1-9]\\d*$", v.ip_address_pool.number_of_ip_addresses)))
      )
    ])
    error_message = "`number_of_ip_addresses` must be a string that represents a positive number"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.private_endpoint_network_policies == null || (contains(["Disabled", "Enabled", "NetworkSecurityGroupEnabled", "RouteTableEnabled"], v.private_endpoint_network_policies))
      )
    ])
    error_message = "must be one of: \"Disabled\", \"Enabled\", \"NetworkSecurityGroupEnabled\", \"RouteTableEnabled\""
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.network_security_group_id_wo == null || (can(regex("^(/[^/]+/[^/]+)+$", v.network_security_group_id_wo)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.network_security_group_id_wo_version == null || (v.network_security_group_id_wo_version >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.route_table_id_wo == null || (can(regex("^(/[^/]+/[^/]+)+$", v.route_table_id_wo)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnets : (
        v.route_table_id_wo_version == null || (v.route_table_id_wo_version >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

