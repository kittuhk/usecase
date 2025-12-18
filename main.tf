provider "google" {
    project = "hari-chandu-anunay"
    region = "europe-west12"
}

resource "google_compute_instance" "tf_vms" {
    count = 2
    name = "terraform-${count.index}"
    machine_type = "e2-medium"
    zone = "europe-west12-a"
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }
    network_interface {
      network = "default"
      access_config {
        
      }
    }
    metadata_startup_script = file("startup-script.sh")
}
