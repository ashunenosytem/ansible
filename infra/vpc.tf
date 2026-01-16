resource "aws_vpc" "ansible_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "ansible"
  }
}
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.ansible_vpc.id
}
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.ansible_vpc.id
}
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.ansible_vpc.id
}

resource "aws_route" "internet_ansible" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}
resource "aws_route" "private_nat" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat.id
}

resource "aws_route_table_association" "assoc_ansible" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public_rt.id
}
resource "aws_route_table_association" "private_assoc" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private_rt.id
}
resource "aws_eip" "nat" {
  domain = "vpc"
}
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public.id

  depends_on = [aws_internet_gateway.igw]
}
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.ansible_vpc.id
  cidr_block              = "10.10.1.0/24"
  availability_zone = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "ansible-public-subnet"
  }
}
resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.ansible_vpc.id
  cidr_block        = "10.10.10.0/24"
  map_public_ip_on_launch = false
  availability_zone       = "ap-south-1b"
  tags = {
    Name = "ansible-private-subnet"
  }
}
