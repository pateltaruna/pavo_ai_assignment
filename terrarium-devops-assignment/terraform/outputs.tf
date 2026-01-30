output "sandboxes" {
  value = {
    for s in module.sandbox :
    s.sandbox_name => {
      vm_ip           = s.vm_ip
      service_account = s.service_account
    }
  }
}