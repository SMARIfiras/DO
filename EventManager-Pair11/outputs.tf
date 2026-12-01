output "backend_deployment" {
  description = "Backend Deployment name"
  value       = module.backend.deployment_name
}

output "backend_service" {
  description = "Backend ClusterIP Service name"
  value       = module.backend.service_name
}

output "frontend_deployment" {
  description = "Frontend Deployment name"
  value       = module.frontend.deployment_name
}

output "frontend_service" {
  description = "Frontend LoadBalancer Service name"
  value       = module.frontend.service_name
}

