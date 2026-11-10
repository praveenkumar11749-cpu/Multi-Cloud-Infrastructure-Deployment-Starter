output "resource_group_name" {
  value       = module.network.resource_group_name
  description = "Created resource group name"
}
output "virtual_network_id" {
  value       = module.network.virtual_network_id
  description = "Created virtual network ID"
}
output "subnet_id" {
  value       = module.network.subnet_id
  description = "Created subnet ID"
}
