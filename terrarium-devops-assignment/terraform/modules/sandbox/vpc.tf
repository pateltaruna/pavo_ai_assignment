resource "google_compute_network" "vpc" {
  name = "sandbox-${var.sandbox_id}-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "sandbox-${var.sandbox_id}-subnet"
  ip_cidr_range = "10.${var.sandbox_id}.0.0/24"
  region        = var.region
  network       = google_compute_network.vpc.id
}