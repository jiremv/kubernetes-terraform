############################################
# CORE
############################################

variable "region" {
  default = "us-east-1"
}

variable "environment" {
  default = "dev"
}

variable "project_name" {
  default = "k8s-app"
}

############################################
# REMOTE STATE (INFRASTRUCTURE)
############################################

variable "remote_state_bucket" {
  default = "jiremv-terraform-archivos"
}

variable "infrastructure_state_key" {
  default = "k8s-app/dev/infrastructure.tfstate"
}