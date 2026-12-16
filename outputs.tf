###############################################################################
# Network
###############################################################################

output "region" {
  value = var.region
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "vpc_name" {
  value = module.vpc.vpc_name
}

output "private_subnet_ids" {
  value = module.private_subnets.subnet_ids
}

output "public_subnet_ids" {
  value = module.public_subnets.subnet_ids
}

###############################################################################
# EKS
###############################################################################

output "cluster_name" {
  value = module.eks_cluster.cluster_name
}

output "cluster_arn" {
  value = module.eks_cluster.cluster_arn
}

output "cluster_endpoint" {
  value = module.eks_cluster.cluster_endpoint
}

output "node_role_arn" {
  value = module.eks_node_role.role_arn
}

output "oidc_issuer_url" {
  value = module.eks_cluster.oidc_issuer_url
}

output "oidc_provider_arn" {
  value = one(module.eks_oidc_provider[*].oidc_provider_arn)
}

output "configure_kubectl" {
  description = "Run this to point kubectl at the cluster."
  value       = "aws eks update-kubeconfig --region ${var.region} --name ${module.eks_cluster.cluster_name}"
}

###############################################################################
# ECR
###############################################################################

output "ecr_arn" {
  value = module.ecr.ecr_arn
}

output "ecr_repository_url" {
  value = module.ecr.repository_url
}
