resource "google_service_account" "sandbox_sa" {
  account_id   = "sandbox-${var.sandbox_id}-sa"
  display_name = "Sandbox ${var.sandbox_id} SA"
}