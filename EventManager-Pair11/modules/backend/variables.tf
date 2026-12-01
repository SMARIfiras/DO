variable "docker_username" {
  description = "Docker Hub username hosting the backend image"
  type        = string
  default     = "smrfiras1"
}

variable "image_tag" {
  description = "Docker image tag for the backend container"
  type        = string
  default     = "latest"
}

variable "replicas" {
  description = "Number of backend pod replicas"
  type        = number
  default     = 2
}

