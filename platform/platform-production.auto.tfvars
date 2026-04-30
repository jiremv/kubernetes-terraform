region       = "us-east-1"
environment  = "dev"
project_name = "k8s-app"

############################################
# REMOTE STATE (conecta con infrastructure)
############################################
remote_state_bucket      = "jiremv-terraform-archivos"
infrastructure_state_key = "k8s-app/dev/infrastructure.tfstate"