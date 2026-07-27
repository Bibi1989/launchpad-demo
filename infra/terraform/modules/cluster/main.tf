resource "google_container_cluster" "gke" {
  name                     = "lp-${var.environment_id}-gke"
  project                  = var.project_id
  location                 = var.region
  remove_default_node_pool = true
  initial_node_count       = 1
  network                  = var.network

  resource_labels = {
    EnvironmentId  = var.environment_id
    Owner          = var.owner
    CreatedBy      = var.created_by
    TTL_Expiration = var.ttl_expiration
  }
}

resource "google_container_node_pool" "gke_primary" {
  name       = "lp-${var.environment_id}-primary"
  project    = var.project_id
  location   = var.region
  cluster    = google_container_cluster.gke.name
  node_count = 2

  node_config {
    machine_type = "e2-standard-4"

    labels = {
      EnvironmentId  = var.environment_id
      Owner          = var.owner
      CreatedBy      = var.created_by
      TTL_Expiration = var.ttl_expiration
    }
  }
}
