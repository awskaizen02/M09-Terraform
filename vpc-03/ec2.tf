resource "aws_instance" "Jump" {
  ami           = var.ec2_config.ami
  instance_type = var.ec2_config.instance_type
  subnet_id     = aws_subnet.SN-1.id
  tags = { Name = "ec2-Jump" }
}

resource "aws_instance" "app-1" {
  ami           = var.ec2_config.ami
  instance_type = var.ec2_config.instance_type
  subnet_id     = aws_subnet.SN-2.id
  tags = { Name = "ec2-app-1" }
}
