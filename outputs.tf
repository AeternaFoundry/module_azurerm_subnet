output "subnets_id" {
  description = "Map of id values across all subnets, keyed the same as var.subnets except keys with no id are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.id if v.id != null && length(v.id) > 0 }
}
output "subnets_address_prefixes" {
  description = "Map of address_prefixes values across all subnets, keyed the same as var.subnets except keys with no address_prefixes are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.address_prefixes if v.address_prefixes != null && length(v.address_prefixes) > 0 }
}
output "subnets_default_outbound_access_enabled" {
  description = "Map of default_outbound_access_enabled values across all subnets, keyed the same as var.subnets except keys with no default_outbound_access_enabled are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.default_outbound_access_enabled if v.default_outbound_access_enabled != null }
}
output "subnets_delegation" {
  description = "Map of delegation values across all subnets, keyed the same as var.subnets except keys with no delegation are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.delegation if v.delegation != null && length(v.delegation) > 0 }
}
output "subnets_ip_address_pool" {
  description = "Map of ip_address_pool values across all subnets, keyed the same as var.subnets except keys with no ip_address_pool are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => one(v.ip_address_pool) if v.ip_address_pool != null && length(v.ip_address_pool) > 0 }
}
output "subnets_name" {
  description = "Map of name values across all subnets, keyed the same as var.subnets except keys with no name are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.name if v.name != null && length(v.name) > 0 }
}
output "subnets_network_security_group_id" {
  description = "Map of network_security_group_id values across all subnets, keyed the same as var.subnets except keys with no network_security_group_id are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.network_security_group_id if v.network_security_group_id != null && length(v.network_security_group_id) > 0 }
}
output "subnets_network_security_group_id_wo_version" {
  description = "Map of network_security_group_id_wo_version values across all subnets, keyed the same as var.subnets except keys with no network_security_group_id_wo_version are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.network_security_group_id_wo_version if v.network_security_group_id_wo_version != null }
}
output "subnets_private_endpoint_network_policies" {
  description = "Map of private_endpoint_network_policies values across all subnets, keyed the same as var.subnets except keys with no private_endpoint_network_policies are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.private_endpoint_network_policies if v.private_endpoint_network_policies != null && length(v.private_endpoint_network_policies) > 0 }
}
output "subnets_private_link_service_network_policies_enabled" {
  description = "Map of private_link_service_network_policies_enabled values across all subnets, keyed the same as var.subnets except keys with no private_link_service_network_policies_enabled are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.private_link_service_network_policies_enabled if v.private_link_service_network_policies_enabled != null }
}
output "subnets_resource_group_name" {
  description = "Map of resource_group_name values across all subnets, keyed the same as var.subnets except keys with no resource_group_name are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.resource_group_name if v.resource_group_name != null && length(v.resource_group_name) > 0 }
}
output "subnets_route_table_id" {
  description = "Map of route_table_id values across all subnets, keyed the same as var.subnets except keys with no route_table_id are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.route_table_id if v.route_table_id != null && length(v.route_table_id) > 0 }
}
output "subnets_route_table_id_wo_version" {
  description = "Map of route_table_id_wo_version values across all subnets, keyed the same as var.subnets except keys with no route_table_id_wo_version are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.route_table_id_wo_version if v.route_table_id_wo_version != null }
}
output "subnets_service_endpoint" {
  description = "Map of service_endpoint values across all subnets, keyed the same as var.subnets except keys with no service_endpoint are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.service_endpoint if v.service_endpoint != null && length(v.service_endpoint) > 0 }
}
output "subnets_service_endpoint_policy_ids" {
  description = "Map of service_endpoint_policy_ids values across all subnets, keyed the same as var.subnets except keys with no service_endpoint_policy_ids are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.service_endpoint_policy_ids if v.service_endpoint_policy_ids != null && length(v.service_endpoint_policy_ids) > 0 }
}
output "subnets_sharing_scope" {
  description = "Map of sharing_scope values across all subnets, keyed the same as var.subnets except keys with no sharing_scope are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.sharing_scope if v.sharing_scope != null && length(v.sharing_scope) > 0 }
}
output "subnets_virtual_network_name" {
  description = "Map of virtual_network_name values across all subnets, keyed the same as var.subnets except keys with no virtual_network_name are omitted"
  value       = { for k, v in azurerm_subnet.subnets : k => v.virtual_network_name if v.virtual_network_name != null && length(v.virtual_network_name) > 0 }
}

