module "sandbox" {
  count  = var.sandbox_count
  source = "./modules/sandbox"

  sandbox_id = count.index
  project_id = var.project_id
  region     = var.region
}