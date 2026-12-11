variable "project_name" {
  description = "The name of the project for tagging resources"
  type        = string
  default     = "WebApp_ASG"
}

##################################################
variable "vpc_id" {
  description = "The ID of the VPC where the security group will be created"
  type        = string
}
