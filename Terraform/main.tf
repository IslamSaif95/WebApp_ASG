module "vpc" {
  source = "./Modules/VPC"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  AZ_count             = var.AZ_count
  AZ_names             = var.AZ_names
}

module "sg" {
  source           = "./Modules/SG"
  vpc_id           = module.vpc.vpc_id
  project_name     = var.project_name
  igress_from_port = var.igress_from_port
  igress_to_port   = var.igress_to_port
  egress_from_port = var.egress_from_port
  egress_to_port   = var.egress_to_port
}

module "asg" {
  source             = "./Modules/ASG"
  security_group_id  = module.sg.webapp_sg_id
  private_subnet_ids = module.vpc.private_subnet_ids
  target_group_arn   = module.lb.target_group_arn
  project_name       = var.project_name
  instance_type      = var.instance_type
  desired_capacity   = var.desired_capacity
  max_size           = var.max_size
  min_size           = var.min_size
}

module "lb" {
  source            = "./Modules/LB"
  AZ_names          = var.AZ_names
  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  security_group_id = module.sg.webapp_sg_id
  public_subnet_ids = module.vpc.public_subnet_ids
}
