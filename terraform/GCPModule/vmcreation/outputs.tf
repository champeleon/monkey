# File: outputs.tf

output "vm_name" {
  value = google_compute_instance.vm_instance.name
}

output "vm_internal_ip" {
  value = google_compute_instance.vm_instance.network_interface[0].network_ip
}

output "vm_external_ip" {
  value = lower(coalesce(var.enable_public_ip, "false")) == "true" ? try(google_compute_instance.vm_instance.network_interface[0].access_config[0].nat_ip, "No external IP assigned") : "No external IP"
}

output "vm_self_link" {
  value = google_compute_instance.vm_instance.self_link
}

output "terraform_run_id" {
  value = uuid()
}