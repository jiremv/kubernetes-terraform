region       = "us-east-1"
environment  = "dev"
project_name = "k8s-app"

############################################
# EKS
############################################
cluster_version    = "1.34"
node_instance_types = ["t3.medium"]

node_min_size     = 1
node_desired_size = 2
node_max_size     = 3

############################################
# NETWORK (opcional pero recomendado)
############################################
vpc_cidr = "10.0.0.0/16"

public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]