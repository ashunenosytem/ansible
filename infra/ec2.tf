resource "aws_instance" "public" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public.id
  key_name      = "bastionNew"

  vpc_security_group_ids = [aws_security_group.public_sg.id]

  tags = {
    Name = "public-host"
  }
}

resource "aws_instance" "private_1" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  key_name               = "bastionNew"

  
  tags = {
    Name = "private-ec2-1"
  }
}
resource "aws_instance" "private_2" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  key_name               = "bastionNew"

  
  tags = {
    Name = "private-ec2-2"
  }
}
resource "aws_instance" "private_3" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  key_name               = "bastionNew"

  
  tags = {
    Name = "private-ec2-3"
  }
}