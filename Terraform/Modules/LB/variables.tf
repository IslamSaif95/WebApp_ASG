variable "project_name" {
  description = "The name of the project for tagging resources"
  type        = string
}

variable "AZ_names" {
  description = "List of availability zone names to use for subnets"
  type        = list(string)
}

variable "vpc_id" {
  description = "The ID of the VPC where the load balancer will be created"
  type        = string
}

variable "security_group_id" {
  description = "The ID of the security group to associate with the load balancer"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of subnet IDs where the load balancer will be created"
  type        = list(string)
}
