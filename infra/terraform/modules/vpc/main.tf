resource "google_compute_network" "vpc" {
  name                    = "lp-${var.environment_id}-vpc"
  project                 = var.project_id
  auto_create_subnetworks = false

  labels = {
    EnvironmentId  = var.environment_id
    Owner          = var.owner
    CreatedBy      = var.created_by
    TTL_Expiration = var.ttl_expiration
  }
}

resource "google_compute_subnetwork" "subnet" {
  name          = "lp-${var.environment_id}-subnet"
  project       = var.project_id
  region        = var.region
  network       = google_compute_network.vpc.id
  ip_cidr_range = "10.10.0.0/20"

  labels = {
    EnvironmentId  = var.environment_id
    Owner          = var.owner
    CreatedBy      = var.created_by
    TTL_Expiration = var.ttl_expiration
  }
}
