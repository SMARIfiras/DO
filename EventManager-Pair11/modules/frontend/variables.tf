variable "docker_username" {
  description = "Docker Hub username hosting the frontend image"
  type        = string
  default     = "smrfiras1"
}

variable "image_tag" {
  description = "Docker image tag for the frontend container"
  type        = string
  default     = "latest"
}

variable "replicas" {
  description = "Number of frontend pod replicas"
  type        = number
  default     = 2
}

variable "laptop_a_ip" {
  description = "LAN or Tailscale IP address of Laptop A (Backend)"
  type        = string
  default     = "10.40.119.97"
}

