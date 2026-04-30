############################################
# SNS
############################################

output "sns_topic_arn" {
  description = "ARN del SNS de alertas"
  value       = aws_sns_topic.platform_alerts.arn
}

############################################
# SECURITY GROUP
############################################

output "app_security_group_id" {
  description = "Security Group para servicios internos"
  value       = aws_security_group.app_internal.id
}

############################################
# INFRASTRUCTURE (REMOTE STATE)
############################################

output "cluster_name" {
  description = "Nombre del cluster EKS"
  value       = local.cluster_name
}

output "vpc_id" {
  description = "VPC usada por el cluster"
  value       = local.vpc_id
}