resource "aws_subnet" "SN-1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_cidrs["SN-1"]
  availability_zone       = var.azs[0]
  map_public_ip_on_launch = var.enable_public_ip
  tags = { Name = "SN-1" }
}

resource "aws_subnet" "SN-2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_cidrs["SN-2"]
  availability_zone       = var.azs[1]
  map_public_ip_on_launch = var.enable_public_ip
  tags = { Name = "SN-2" }
}

resource "aws_subnet" "SN-3" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.subnet_cidrs["SN-3"]
  availability_zone = var.azs[0]
  tags = { Name = "SN-3" }
}

resource "aws_subnet" "SN-4" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.subnet_cidrs["SN-4"]
  availability_zone = var.azs[1]
  tags = { Name = "SN-4" }
}
