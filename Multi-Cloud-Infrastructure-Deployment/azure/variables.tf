variable "resource_group_name" {
  description = "Azure resource group name"
  type        = string
  default     = "rg-multicloud-learning"
}
variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}
variable "vnet_name" {
  description = "Azure virtual network name"
  type        = string
  default     = "vnet-multicloud-learning"
}
variable "vnet_address_space" {
  description = "VNet address space"
  type        = list(string)
  default     = ["10.20.0.0/16"]
}
variable "subnet_name" {
  description = "Subnet name"
  type        = string
  default     = "snet-learning"
}
variable "subnet_prefixes" {
  description = "Subnet address prefixes"
  type        = list(string)
  default     = ["10.20.1.0/24"]
}
