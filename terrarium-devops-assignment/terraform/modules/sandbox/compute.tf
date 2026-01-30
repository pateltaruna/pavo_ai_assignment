resource "google_compute_instance" "vm" {
  name         = "sandbox-${var.sandbox_id}-vm"
  machine_type = "e2-micro"
  zone         = "${var.region}-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {}
  }

  service_account {
    email  = google_service_account.sandbox_sa.email
    scopes = ["cloud-platform"]
  }
}