variable "project_name" {
  description = "The name of the project for tagging resources"
  type        = string
  default     = "WebApp_ASG"
}
##################################################
variable "igress_from_port" {
  description = "The starting port for ingress traffic"
  type        = number
}
variable "igress_to_port" {
  description = "The ending port for ingress traffic"
  type        = number
}

variable "egress_from_port" {
  description = "The starting port for egress traffic"
  type        = number
}
variable "egress_to_port" {
  description = "The ending port for egress traffic"
  type        = number
}

##################################################
variable "vpc_id" {
  description = "The ID of the VPC where the security group will be created"
  type        = string
}
