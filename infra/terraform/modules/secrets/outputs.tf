output "secret_name" {
  value = kubernetes_secret.app_secrets.metadata[0].name
}
