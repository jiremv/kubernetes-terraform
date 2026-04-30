############################################
# EKS
############################################

output "cluster_name" {
  description = "Nombre del cluster EKS"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "Endpoint del cluster"
  value       = module.eks.cluster_endpoint
}

output "cluster_security_group_id" {
  description = "Security Group del cluster"
  value       = module.eks.cluster_security_group_id
}

############################################
# VPC
############################################

output "vpc_id" {
  description = "ID de la VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Subnets públicas"
  value       = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "Subnets privadas"
  value       = module.vpc.private_subnets
}

############################################
# META
############################################

output "region" {
  description = "Región AWS"
  value       = var.region
}