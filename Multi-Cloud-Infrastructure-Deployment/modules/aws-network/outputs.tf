output "vpc_id" {
  value       = aws_vpc.this.id
  description = "Created VPC ID"
}
output "public_subnet_id" {
  value       = aws_subnet.public.id
  description = "Created public subnet ID"
}
