resource "aws_security_group" "main" {
  name        = "${var.project_name}-SG"
  description = "Security group for ${var.project_name}"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = var.igress_from_port
    to_port     = var.igress_to_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = var.egress_from_port
    to_port     = var.egress_to_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
