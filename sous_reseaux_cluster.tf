
# PUBLIC SUBNET (For Internet-facing ALBs/NLBs)
resource "aws_subnet" "public_eu-west-3a" {
  vpc_id                  = aws_vpc.eks_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "eu-west-3a"
  map_public_ip_on_launch = true

  tags = {
    "Name"                                            = "eks-public-eu-west-3a"
    "kubernetes.io/role/elb"                          = "1"        # L'équilibrage de charge public (ELB) va ici
    "kubernetes.io/cluster/${var.nom_du_cluster}"     = "shared"   # enregistrement du cluster EKS dans le sous-réseau public
  }
}

# PUBLIC SUBNET #2 (2e AZ, requise par l'ALB Controller pour un ALB internet-facing)
resource "aws_subnet" "public_eu-west-3b" {
  vpc_id                  = aws_vpc.eks_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "eu-west-3b"
  map_public_ip_on_launch = true

  tags = {
    "Name"                                            = "eks-public-eu-west-3b"
    "kubernetes.io/role/elb"                          = "1"
    "kubernetes.io/cluster/${var.nom_du_cluster}"     = "shared"
  }
}

resource "aws_route_table_association" "public_rt_assoc_3b" {
  subnet_id      = aws_subnet.public_eu-west-3b.id
  route_table_id = aws_route_table.public_rt.id
}

# PRIVATE SUBNET (For Worker Nodes & Internal ALBs)
resource "aws_subnet" "privee_eu-west-3b" {
  vpc_id            = aws_vpc.eks_vpc.id
  cidr_block        = "10.0.10.0/24"
  availability_zone = "eu-west-3b"

  tags = {
    "Name"                                            = "eks-private-eu-west-3b"
    "kubernetes.io/role/internal-elb"                 = "1"        # L'équilibrage de charge privé (ELB) va ici
    "kubernetes.io/cluster/${var.nom_du_cluster}"     = "shared"   # enregistrement du cluster EKS dans le sous-réseau privé
  }
}