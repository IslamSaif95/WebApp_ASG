variable "project_name" {
  description = "The name of the project for tagging resources"
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}
######################################################
variable "AZ_count" {
  description = "The number of availability zones to use for subnets"
  type        = number
}

variable "AZ_names" {
  description = "List of availability zone names to use for subnets"
  type        = list(string)
}
######################################################
variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}
######################################################
