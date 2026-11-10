output "resource_group_name" {
  value       = azurerm_resource_group.this.name
  description = "Created resource group name"
}
output "virtual_network_id" {
  value       = azurerm_virtual_network.this.id
  description = "Created virtual network ID"
}
output "subnet_id" {
  value       = azurerm_subnet.this.id
  description = "Created subnet ID"
}
