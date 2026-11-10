variable "aws_region" {
  description = "AWS region for this learning deployment"
  type        = string
  default     = "ap-south-1"
}
variable "project_name" {
  description = "Prefix used to name AWS resources"
  type        = string
  default     = "multicloud-learning"
}
variable "vpc_cidr" {
  description = "VPC IPv4 CIDR block"
  type        = string
  default     = "10.10.0.0/16"
}
variable "public_subnet_cidr" {
  description = "Public subnet IPv4 CIDR block"
  type        = string
  default     = "10.10.1.0/24"
}
variable "availability_zone" {
  description = "Availability Zone in the selected AWS region"
  type        = string
  default     = "ap-south-1a"
}
