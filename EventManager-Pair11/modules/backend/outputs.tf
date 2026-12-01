output "pvc_name" {
  description = "Name of the SQLite PersistentVolumeClaim"
  value       = kubernetes_persistent_volume_claim.sqlite-pvc.metadata[0].name
}

output "deployment_name" {
  description = "Name of the backend Kubernetes Deployment"
  value       = kubernetes_deployment.backend-deployment.metadata[0].name
}

output "service_name" {
  description = "Name of the backend Kubernetes ClusterIP Service"
  value       = kubernetes_service.backend-service.metadata[0].name
}

output "service_port" {
  description = "Port exposed by the backend ClusterIP Service"
  value       = kubernetes_service.backend-service.spec[0].port[0].port
}

