variable "kube_config_path" {
  description = "Path to kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "kube_context" {
  description = "Kubernetes context name"
  type        = string
  default     = "docker-desktop"
}

variable "docker_username" {
  description = "Docker Hub username hosting the Event Manager images"
  type        = string
  default     = "smrfiras1"
}

variable "backend_image_tag" {
  description = "Docker image tag for the backend service"
  type        = string
  default     = "latest"
}

variable "frontend_image_tag" {
  description = "Docker image tag for the frontend service"
  type        = string
  default     = "latest"
}

variable "backend_replicas" {
  description = "Number of backend deployment replicas"
  type        = number
  default     = 2
}

variable "frontend_replicas" {
  description = "Number of frontend deployment replicas"
  type        = number
  default     = 2
}

variable "laptop_a_ip" {
  description = "Local LAN or Tailscale IP address of Laptop A"
  type        = string
  default     = "10.40.119.97"
}

