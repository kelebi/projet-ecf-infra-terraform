
# INTERNET GATEWAY (for the public subnet)
resource "aws_internet_gateway" "eks_igw" {
  vpc_id = aws_vpc.eks_vpc.id

  tags = {
    Name = "${var.nom_vpc_infoline}-igw"
  }
}

# PUBLIC ROUTE TABLE
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.eks_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eks_igw.id
  }

  tags = {
    Name = "${var.nom_vpc_infoline}-public-rt"
  }
}

resource "aws_route_table_association" "public_rt_assoc" {
  subnet_id      = aws_subnet.public_eu-west-3a.id
  route_table_id = aws_route_table.public_rt.id
}

# EIP + NAT GATEWAY (lives in the public subnet, gives the private subnet internet access)
resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name = "${var.nom_vpc_infoline}-nat-eip"
  }
}

resource "aws_nat_gateway" "eks_nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_eu-west-3a.id

  tags = {
    Name = "${var.nom_vpc_infoline}-nat"
  }

  depends_on = [aws_internet_gateway.eks_igw]
}

# PRIVATE ROUTE TABLE
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.eks_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.eks_nat.id
  }

  tags = {
    Name = "${var.nom_vpc_infoline}-private-rt"
  }
}

resource "aws_route_table_association" "private_rt_assoc" {
  subnet_id      = aws_subnet.privee_eu-west-3b.id
  route_table_id = aws_route_table.private_rt.id
}
