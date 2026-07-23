variable "sous_reseaux_public" {
  description = "La liste des IDs des sous-réseaux publics pour le cluster EKS."
  type        = list(string)
  default     = ["10.0.128.0/17"]

}


variable "sous_reseaux_privee" {
  description = "La liste des IDs des sous-réseaux privés pour le cluster EKS."
  type        = list(string)
  default     = ["10.0.0.0/17"]
}



variable "nom_du_cluster" {
  description = "Le nom du cluster EKS."
  type        = string
  default     = "infoline-eks-cluster"
}


variable "cidr_block_vpc" {
  description = "Le bloc CIDR de la VPC."
  type        = string
  default     = "10.0.0.0/16"
}


variable "nom_vpc_infoline" {
  description = "Le nom de la VPC."
  type        = string
  default     = "vpc-infoline"
}





