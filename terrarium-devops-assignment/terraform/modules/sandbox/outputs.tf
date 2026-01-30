output "sandbox_name" {
  value = "sandbox-${var.sandbox_id}"
}

output "vm_ip" {
  value = google_compute_instance.vm.network_interface[0].access_config[0].nat_ip
}

output "service_account" {
  value = google_service_account.sandbox_sa.email
}