
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc

resource "aws_vpc" "dvpc" {
  cidr_block = "10.0.0.0/24"
  enable_dns_hostnames = true

  tags = {
    Name = "DVPC"
  }

}

resource "aws_internet_gateway" "digw" {
  vpc_id = aws_vpc.dvpc.id

  tags = {
    Name = "DIGW"
  }
}

resource "aws_subnet" "dsn-1" {
  vpc_id     = aws_vpc.dvpc.id
  cidr_block = "10.0.0.0/28"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "DSN-1"
  }
}

resource "aws_subnet" "dsn-2" {
  vpc_id     = aws_vpc.dvpc.id
  cidr_block = "10.0.0.16/28"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true  

  tags = {
    Name = "DSN-2"
  }
}
resource "aws_subnet" "dsn-3" {
  vpc_id     = aws_vpc.dvpc.id
  cidr_block = "10.0.0.32/28"
  availability_zone       = "ap-south-1a"
  
  tags = {
    Name = "DSN-3"
  }
}


resource "aws_subnet" "dsn-4" {
  vpc_id     = aws_vpc.dvpc.id
  cidr_block = "10.0.0.48/28"
  availability_zone       = "ap-south-1b"
  
  tags = {
    Name = "DSN-4"
  }
}

# --- Public Route Table ---

resource "aws_route_table" "dpubrt" {
  vpc_id = aws_vpc.dvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.digw.id
  }

  tags = {
    Name = "DPUB-RT"
  }
}

resource "aws_route_table_association" "dsn-1-assoc" {
  subnet_id      = aws_subnet.dsn-1.id
  route_table_id = aws_route_table.dpubrt.id
}

resource "aws_route_table_association" "dsn-2-assoc" {
  subnet_id      = aws_subnet.dsn-2.id
  route_table_id = aws_route_table.dpubrt.id
}

# --- Private Route Table ---

resource "aws_route_table" "dpri-rt" {
  vpc_id = aws_vpc.dvpc.id

  tags = {
    Name = "DPRI-RT"
  }
}

resource "aws_route_table_association" "dsn-3_assoc" {
  subnet_id      = aws_subnet.dsn-3.id
  route_table_id = aws_route_table.dpri-rt.id
}

resource "aws_route_table_association" "dsn-4-assoc" {
  subnet_id      = aws_subnet.dsn-4.id
  route_table_id = aws_route_table.dpri-rt.id
}

resource "aws_security_group" "dsg01" {
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic"
  vpc_id      = aws_vpc.dvpc.id

  ingress {
    description = "SSH from MyIP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_ssh_sg"
  }
}


resource "aws_instance" "ec2_public_a" {
  ami                    = "ami-07a00cf47dbbc844c"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.dsn-1.id
  vpc_security_group_ids = [aws_security_group.dsg01.id]

  tags = {
    Name = "EC2-Public-A"
  }
}