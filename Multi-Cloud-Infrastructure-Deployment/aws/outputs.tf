output "vpc_id" {
  description = "Created VPC ID"
  value       = module.network.vpc_id
}
output "public_subnet_id" {
  description = "Created public subnet ID"
  value       = module.network.public_subnet_id
}
