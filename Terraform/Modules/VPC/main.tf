resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-VPC"
  }
}

################################################

resource "aws_subnet" "public" {
  count                   = var.AZ_count
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidrs[count.index]
  map_public_ip_on_launch = true
  availability_zone       = var.AZ_names[count.index]

  tags = {
    Name = "${var.project_name}-Public-Subnet-${count.index + 1}"
  }
}

resource "aws_subnet" "private" {
  count             = var.AZ_count
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = var.AZ_names[count.index]

  tags = {
    Name = "${var.project_name}-Private-Subnet-${count.index + 1}"
  }
}

################################################

resource "aws_eip" "for_natGW" {
  count  = var.AZ_count
  domain = "vpc"

  tags = {
    Name = "${var.project_name}-NAT-EIP-${count.index + 1}"
  }
}

resource "aws_nat_gateway" "main" {
  count         = var.AZ_count
  depends_on    = [aws_internet_gateway.main]
  allocation_id = aws_eip.for_natGW[count.index].id
  subnet_id     = aws_subnet.public[count.index].id

  tags = {
    Name = "${var.project_name}-NAT-GW-${count.index + 1}"
  }
}
################################################

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-IGW"
  }
}
################################################

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-Public-Route-Table"
  }
}

resource "aws_route" "public" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}

resource "aws_route_table_association" "public" {
  count          = var.AZ_count
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

################################################

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id
  count  = var.AZ_count
  tags = {
    Name = "${var.project_name}-Private-Route-Table"
  }
}

resource "aws_route" "private" {
  count                  = var.AZ_count
  route_table_id         = aws_route_table.private[count.index].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main[count.index].id
}

resource "aws_route_table_association" "private" {
  count          = var.AZ_count
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private[count.index].id
}
