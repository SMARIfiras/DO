resource "kubernetes_persistent_volume_claim" "sqlite-pvc" {
  metadata {
    name = "sqlite-pvc"
    labels = {
      app = "backend"
    }
  }

  wait_until_bound = false

  spec {
    access_modes = ["ReadWriteOnce"]

    resources {
      requests = {
        storage = "1Gi"
      }
    }
  }
}

resource "kubernetes_deployment" "backend-deployment" {
  metadata {
    name = "backend-deployment"
    labels = {
      app = "backend"
    }
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = {
        app = "backend"
      }
    }

    template {
      metadata {
        labels = {
          app = "backend"
        }
      }

      spec {
        security_context {
          run_as_user     = 1000
          run_as_non_root = true
          fs_group        = 1000
        }

        container {
          name              = "backend"
          image             = "${var.docker_username}/eventmanager-backend:${var.image_tag}"
          image_pull_policy = "IfNotPresent"

          port {
            name           = "http"
            container_port = 8000
          }

          env {
            name  = "DATABASE_URL"
            value = "sqlite:////app/data/events.db"
          }

          security_context {
            run_as_user                = 1000
            run_as_non_root            = true
            allow_privilege_escalation = false
          }

          resources {
            limits = {
              cpu    = "500m"
              memory = "512Mi"
            }
            requests = {
              cpu    = "100m"
              memory = "128Mi"
            }
          }

          liveness_probe {
            http_get {
              path = "/events/"
              port = 8000
            }
            initial_delay_seconds = 5
            period_seconds        = 10
          }

          readiness_probe {
            http_get {
              path = "/events/"
              port = 8000
            }
            initial_delay_seconds = 3
            period_seconds        = 5
          }

          volume_mount {
            mount_path = "/app/data"
            name       = "sqlite-storage"
          }
        }

        volume {
          name = "sqlite-storage"

          persistent_volume_claim {
            claim_name = kubernetes_persistent_volume_claim.sqlite-pvc.metadata[0].name
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "backend-service" {
  metadata {
    name = "backend-service"
    labels = {
      app = "backend"
    }
  }

  spec {
    type = "ClusterIP"

    selector = {
      app = "backend"
    }

    port {
      name        = "http"
      protocol    = "TCP"
      port        = 8000
      target_port = 8000
    }
  }
}

