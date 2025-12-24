terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  zone = "ru-central1-b"
}

data "yandex_compute_image" "ubuntu" {
    family = "ubuntu-2204-lts"
}

resource "yandex_compute_disk" "testvm" {
    name = "app-disk"
    type = "network-ssd"
    zone = "ru-central1-b"
    image_id = data.yandex_compute_image.ubuntu.image_id
    size = var.disk_size
}

resource "yandex_compute_instance" "testvm" {
    name = "app-future-vm"

    resources {
        cores = var.cores
        memory = var.ram
    }

    boot_disk {
        disk_id = yandex_compute_disk.testvm.id
    }

    network_interface {
        subnet_id = "e2lov0s1ed8mq6ihamlh"
        nat = true
    }

    metadata = {
        ssh-keys = var.public_key
        user-data = "${file("./meta.txt")}"
    }
}