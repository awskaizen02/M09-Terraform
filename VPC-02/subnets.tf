# --- Public Subnets ---

resource "aws_subnet" "TSN1" {
  vpc_id                  = aws_vpc.TVPC.id
  cidr_block              = "192.168.0.0/28"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "TSN1"
  }
}

resource "aws_subnet" "TSN2" {
  vpc_id                  = aws_vpc.TVPC.id
  cidr_block              = "192.168.0.16/28"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "TSN2"
  }
}

# --- Private Subnets ---

resource "aws_subnet" "TSN3" {
  vpc_id            = aws_vpc.TVPC.id
  cidr_block        = "192.168.0.32/28"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "TSN3"
  }
}

resource "aws_subnet" "TSN4" {
  vpc_id            = aws_vpc.TVPC.id
  cidr_block        = "192.168.0.48/28"
  availability_zone = "ap-south-1b"

  tags = {
    Name = "TSN4"
  }
}