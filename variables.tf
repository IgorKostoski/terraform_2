variable "yc_token" {
    description = "Yandex Cloud OAuth token"
    type        = string
    sensitive   = true
}


variable "yc_cloud_id" {
    description = "Yandex Cloud ID"
    type        = string
}


variable "yc_folder_id" {
    description = "Yandex Cloud Folder ID"
    type        = string
}


variable "yc_zone"  {
    description = "Yandex Cloud availability zone"
    default     = "ru-central1-a"
}


variable "public_key_path" {
    description = "Path to the public SSH key for the VM"
    type        = string
}


variable "image_family" {
    description   = "The OS image family to use for the VM.  e.g., 'ubuntu-2004-lts'"
    type          = string
    default       = "ubuntu-2004-lts"
}


variable "env_config" {
    description      = "Configuration map for different enviroments"
    type             = map(object({
        cores       = number
        memory      = number
        disk        = number
    }))

    default     = {
        "staging"   = {
            cores   = 2 
            memory  = 2 
            disk    = 10    
        },
        "production" = {
            cores   = 4
            memory  = 4
            disk    = 20    
        },
        "default" = {
      cores  = 2
      memory = 2
      disk   = 10
        }
    }
}