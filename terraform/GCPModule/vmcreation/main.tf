# GCP Provider Configuration
provider "google" {
  credentials = var.gcp_credentials_json
  project     = var.project_id
  region      = var.region
  zone        = var.zone
}

# VM Instance Resource
resource "google_compute_instance" "vm_instance" {
  name         = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = var.boot_disk_image
      size  = var.boot_disk_size
    }
  }

  network_interface {
    network = var.network

  dynamic "access_config" {
      for_each = lower(coalesce(var.enable_public_ip, "false")) == "true" ? [1] : []
      content {
        # Ephemeral public IP
      }
    }
  }
}