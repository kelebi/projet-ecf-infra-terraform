
# PUBLIC SUBNET (For Internet-facing ALBs/NLBs)
resource "aws_subnet" "public_eu-west-3a" {
  vpc_id                  = aws_vpc.eks_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "eu-west-3a"
  map_public_ip_on_launch = true

  tags = {
    "Name"                                 = "eks-public-eu-west-3a"
    "kubernetes.io/role/elb"               = "1"        # L'équilibrage de charge public (ELB) va ici
    "kubernetes.io/cluster/vpc-infoline" = "shared"   # enregistrement du cluster EKS dans le sous-réseau public
  }
}

# PRIVATE SUBNET (For Worker Nodes & Internal ALBs)
resource "aws_subnet" "privee_eu-west-3b" {
  vpc_id            = aws_vpc.eks_vpc.id
  cidr_block        = "10.0.10.0/24"
  availability_zone = "eu-west-3b"

  tags = {
    "Name"                                 = "eks-private-eu-west-3b"
    "kubernetes.io/role/internal-elb"      = "1"        # L'équilibrage de charge privé (ELB) va ici
    "kubernetes.io/cluster/vpc-infoline" = "shared"   # enregistrement du cluster EKS dans le sous-réseau privé
  }
}