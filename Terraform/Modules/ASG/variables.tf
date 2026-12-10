variable "project_name" {
  description = "The name of the project for tagging resources"
  type        = string
  default     = "WebApp_ASG"
}
#####################################

variable "instance_type" {
  description = "The type of instance to use for the web application"
  type        = string
}
#####################################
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
#####################################
variable "security_group_id" {
  type = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs where the Auto Scaling group will be created"
  type        = list(string)
}

variable "target_group_arn" {
  description = "The ARN of the target group to associate with the Auto Scaling group"
  type        = string
}
