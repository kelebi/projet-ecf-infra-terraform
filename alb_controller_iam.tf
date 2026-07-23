# IAM policy pour le AWS Load Balancer Controller (permet à l'app d'être exposée
# via un Ingress ALB internet-facing sur le cluster EKS).
#
# Le rôle IRSA qui utilise cette policy (service account
# kube-system/aws-load-balancer-controller) est géré séparément par le stack
# CloudFormation créé par `eksctl create iamserviceaccount` — il n'est pas
# repris ici pour éviter une double gestion (Terraform / CloudFormation) du
# même rôle.
resource "aws_iam_policy" "alb_controller_policy" {
  name   = "AWSLoadBalancerControllerIAMPolicy-projet-ecf"
  policy = file("${path.module}/policies/alb_controller_policy.json")
}
