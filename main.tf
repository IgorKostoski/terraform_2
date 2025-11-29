#  -- main.tf --

# Configure the Yandex Cloud provider

terraform {
    required_providers {
        yandex = {
            source  = "yandex-cloud/yandex"
            version = "~> 0.89.0"
        }
    }
}


locals {
    env =   terraform.workspace 

    vm_settings = var.env_config[local.env]
}

data "yandex_compute_image" "ubuntu" {
    family   = var.image_family
}

provider "yandex" {
    token      = var.yc_token
    cloud_id   = var.yc_cloud_id
    folder_id  = var.yc_folder_id
    zone       = var.yc_zone
}


# 1. Create a Vitual Private Cloud (VPC) network

resource "yandex_vpc_network" "default" {
    name = "net-${local.env}"
}


# 2. Create a subnet within the VPC network 
resource "yandex_vpc_subnet" "default" {
    name       = "subnet-${local.env}"
    zone       = var.yc_zone
    network_id = yandex_vpc_network.default.id
    v4_cidr_blocks =["192.168.10.0/24"]
}

# 3. Create a Compute CLoud instance (Virtual Machine)
resource "yandex_compute_instance" "vm-1" {
    name = "vm-${local.env}"

    resources {
        cores  = local.vm_settings.cores
        memory = local.vm_settings.memory
    }

    boot_disk {
        initialize_params {
            image_id = data.yandex_compute_image.ubuntu.id
            size     = local.vm_settings.disk
        }
    }

    network_interface {
        subnet_id = yandex_vpc_subnet.default.id

        nat = true
    }

    metadata = {
        user-data = <<-EOT
        #cloud-Configure
        users:
            - name: ubuntu
              groups: sudo
              shell: /bin/bash
              sudo: ['ALL=(ALL) NOPASSWD:ALL']
              ssh_authorized_keys:
                - ${file(var.public_key_path)}
       EOT
       
    }
}