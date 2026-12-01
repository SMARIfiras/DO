output "deployment_name" {
  description = "Name of the frontend Kubernetes Deployment"
  value       = kubernetes_deployment.frontend-deployment.metadata[0].name
}

output "service_name" {
  description = "Name of the frontend Kubernetes LoadBalancer Service"
  value       = kubernetes_service.frontend-service.metadata[0].name
}

output "service_port" {
  description = "Port exposed by the frontend LoadBalancer Service"
  value       = kubernetes_service.frontend-service.spec[0].port[0].port
}

