resource "kubernetes_secret" "app_secrets" {
  metadata {
    name      = "lp-${var.environment_id}-secrets"
    namespace = "default"

    labels = {
      EnvironmentId  = var.environment_id
      Owner          = var.owner
      CreatedBy      = var.created_by
      TTL_Expiration = var.ttl_expiration
    }
  }

  type = "Opaque"
}
