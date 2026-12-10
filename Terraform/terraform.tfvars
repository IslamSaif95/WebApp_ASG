### VPC variables ####
project_name         = "WebApp-ASG"
vpc_cidr             = "10.0.0.0/16"
AZ_count             = 3
AZ_names             = ["us-east-1a", "us-east-1b", "us-east-1c"]
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
private_subnet_cidrs = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]

### SG variables ####

igress_from_port = 22
igress_to_port   = 80
egress_from_port = 22
egress_to_port   = 80

### ASG variables ####

instance_type    = "t2.micro"
desired_capacity = 3
max_size         = 5
min_size         = 1
