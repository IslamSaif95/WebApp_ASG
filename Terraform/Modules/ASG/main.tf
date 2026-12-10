data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  owners = ["099720109477"] # Canonical
}


resource "aws_launch_template" "webapp" {
  name_prefix            = "${var.project_name}-webapp-template"
  image_id               = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [var.security_group_id]
  user_data              = filebase64("${path.module}/../../../user_data.sh")

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${var.project_name}-webapp-instance"
    }
  }
}

resource "aws_autoscaling_group" "webapp" {
  desired_capacity    = var.desired_capacity
  max_size            = var.max_size
  min_size            = var.min_size
  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [var.target_group_arn]
  launch_template {
    id      = aws_launch_template.webapp.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${var.project_name}-webapp-ASG"
    propagate_at_launch = true
  }
}
