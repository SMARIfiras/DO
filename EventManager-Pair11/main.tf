terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.20"
    }
  }
}

provider "kubernetes" {
  config_path    = var.kube_config_path
  config_context = var.kube_context
}

module "backend" {
  source = "./modules/backend"

  docker_username = var.docker_username
  image_tag       = var.backend_image_tag
  replicas        = var.backend_replicas
}

module "frontend" {
  source = "./modules/frontend"

  docker_username = var.docker_username
  image_tag       = var.frontend_image_tag
  replicas        = var.frontend_replicas
  laptop_a_ip     = var.laptop_a_ip
}

