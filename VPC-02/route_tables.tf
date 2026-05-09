# --- Public Route Table ---

resource "aws_route_table" "TPUB-RT" {
  vpc_id = aws_vpc.TVPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.TIGW.id
  }

  tags = {
    Name = "TPUB-RT"
  }
}

resource "aws_route_table_association" "TSN1_assoc" {
  subnet_id      = aws_subnet.TSN1.id
  route_table_id = aws_route_table.TPUB-RT.id
}

resource "aws_route_table_association" "TSN2_assoc" {
  subnet_id      = aws_subnet.TSN2.id
  route_table_id = aws_route_table.TPUB-RT.id
}

# --- Private Route Table ---

resource "aws_route_table" "TPRI-RT" {
  vpc_id = aws_vpc.TVPC.id

  tags = {
    Name = "TPRI-RT"
  }
}

resource "aws_route_table_association" "TSN3_assoc" {
  subnet_id      = aws_subnet.TSN3.id
  route_table_id = aws_route_table.TPRI-RT.id
}

resource "aws_route_table_association" "TSN4_assoc" {
  subnet_id      = aws_subnet.TSN4.id
  route_table_id = aws_route_table.TPRI-RT.id
}