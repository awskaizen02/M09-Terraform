resource "aws_vpc" "TVPC" {
  cidr_block           = "192.168.0.0/24"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "TVPC"
  }
}

resource "aws_internet_gateway" "TIGW" {
  vpc_id = aws_vpc.TVPC.id

  tags = {
    Name = "TIGW"
  }
}