resource "google_compute_firewall" "internal" {
  name    = "sandbox-${var.sandbox_id}-internal"
  network = google_compute_network.vpc.name

  allow {
    protocol = "all"
  }

  source_ranges = [google_compute_subnetwork.subnet.ip_cidr_range]
}