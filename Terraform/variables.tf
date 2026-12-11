### VPC variables ####

variable "project_name" {
  description = "The name of the project for tagging resources"
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "AZ_count" {
  description = "The number of availability zones to use for subnets"
  type        = number
}

variable "AZ_names" {
  description = "List of availability zone names to use for subnets"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}

### ASG variables ####

variable "instance_type" {
  description = "The type of instance to use for the web application"
  type        = string
}

variable "desired_capacity" {
  description = "The desired number of instances in the Auto Scaling group"
  type        = number
}

variable "max_size" {
  description = "The maximum number of instances in the Auto Scaling group"
  type        = number
}

variable "min_size" {
  description = "The minimum number of instances in the Auto Scaling group"
  type        = number
}

