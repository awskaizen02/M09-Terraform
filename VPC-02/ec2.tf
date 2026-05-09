resource "aws_instance" "T-JUMP" {
  ami                    = "ami-07a00cf47dbbc844c"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.TSN1.id
  vpc_security_group_ids = [aws_security_group.TSG01.id]

  tags = {
    Name = "T-JUMP"
  }
}