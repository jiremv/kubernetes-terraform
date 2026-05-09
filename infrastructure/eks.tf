module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  # --- Básicos ---
  cluster_name    = "${var.project_name}-${var.environment}-eks"
  cluster_version = var.cluster_version

  # Endpoint público (para usar kubectl desde tu PC/WSL)
  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = false

  ############################################
  # ACCESS
  ############################################
  # IRSA (recomendado para addons/ingress/controller, etc.)
  enable_irsa = true

  ############################################
  # NETWORK
  ############################################
  # --- Red (desde tu módulo VPC) ---
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  ############################################
  # ADDONS
  ############################################
  # --- Addons administrados (opcional pero recomendado) ---
  cluster_addons = {
    coredns = {
      most_recent = true
    }
    kube-proxy = {
      most_recent = true
    }
    vpc-cni = {
      most_recent = true
    }
  }

  ############################################
  # NODE GROUPS
  ############################################
  # --- Node Group (AL2023 requerido para 1.34) ---
  eks_managed_node_groups = {
    default = {
      name           = "default"
      instance_types = var.node_instance_types

      ami_type = "AL2023_x86_64_STANDARD"  # 💣 CLAVE para 1.30+

      # tamaños
      desired_size   = var.node_desired_size
      max_size       = var.node_max_size
      min_size       = var.node_min_size

      # disco
      disk_size = 20

      capacity_type = "ON_DEMAND"
      tags = {
        Name = "${var.project_name}-${var.environment}-node"
      }

      # labels útiles
      labels = {
        role = "general"
      }

      # (opcional) taints si quieres separar workloads
      # taints = [{
      #   key    = "dedicated"
      #   value  = "general"
      #   effect = "NO_SCHEDULE"
      # }]
    }
  }  

  ############################################
  # TAGS
  ############################################
  # --- Tags (útiles para LB/ingress/autoscaler) ---  
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }

  access_entries = {
    admin = {
      principal_arn = "arn:aws:iam::545200407638:user/paul"

      policy_associations = {
        admin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    }
  }  

  
}
