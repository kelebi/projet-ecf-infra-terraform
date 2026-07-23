
# Création du cluster EKS avec Terraform

resource "aws_eks_cluster" "infoline_cluster" {
  name     = var.nom_du_cluster
  role_arn = aws_iam_role.eks_cluster_role.arn
  version  = "1.32"

  vpc_config {
    subnet_ids = [aws_subnet.public_eu-west-3a.id, aws_subnet.privee_eu-west-3b.id]
    endpoint_private_access = true
    endpoint_public_access  = true
  }

  tags = {
    Name                                 = var.nom_du_cluster
    "alpha.eksctl.io/cluster-oidc-enabled" = "true" # ajouté par `eksctl utils associate-iam-oidc-provider`
  }

}

resource "aws_eks_node_group" "infoline_nodes" {
  cluster_name    = aws_eks_cluster.infoline_cluster.name
  node_group_name = "infoline-nodes"
  node_role_arn   = aws_iam_role.eks_node_role.arn
  subnet_ids      = [aws_subnet.privee_eu-west-3b.id]

  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 1
  }

  instance_types = ["t3.medium"]
}