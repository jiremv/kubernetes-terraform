module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.0"

  cluster_name    = "${var.project_name}-${var.environment}-eks"
  cluster_version = var.cluster_version

  ############################################
  # NETWORK
  ############################################
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  ############################################
  # ACCESS
  ############################################
  enable_irsa = true

  ############################################
  # NODE GROUPS
  ############################################
  eks_managed_node_groups = {
    default = {
      desired_size   = var.node_desired_size
      max_size       = var.node_max_size
      min_size       = var.node_min_size
      instance_types = var.node_instance_types
      capacity_type  = "ON_DEMAND"

      labels = {
        role = "general"
      }

      tags = {
        Name = "${var.project_name}-${var.environment}-node"
      }
    }
  }

  ############################################
  # ADDONS
  ############################################
  cluster_addons = {
    coredns    = {}
    kube-proxy = {}
    vpc-cni    = {}
  }

  ############################################
  # TAGS
  ############################################
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}