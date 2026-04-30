locals {
  project = var.project_name
  env     = var.environment

  cluster_name = data.terraform_remote_state.infrastructure.outputs.cluster_name
  vpc_id       = data.terraform_remote_state.infrastructure.outputs.vpc_id

  common_tags = {
    Project     = local.project
    Environment = local.env
  }
}