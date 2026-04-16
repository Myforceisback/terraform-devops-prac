variable "cloud_id" {
    description = "Cloud id"
    type = string
    default = "b1g3jddf4nv5e9okle7p"
}

variable "yc_token" {
    description = "Yandex Cloud iam token"
    type = string
    default = ""
}

variable "folder_id" {
    description = "Folder id"
    type = string
    default = "b1g2ip64b6h7qh4d6tfl"
}

variable "vm_name" {
    description = "Name of the virtual machine"
    type        = string
    default     = "chapter5-lesson2-std-043-29"
}

variable "cpu_cores" {
    description = "Number of CPU cores"
    type        = number
    default     = 2
}

variable "memory_gb" {
    description = "Amount of memory in GB"
    type        = number
    default     = 2
}

variable "image_id" {
    description = "ID of the OS image"
    type        = string
    default     = "fd8qa5pcd0l7123dpvhc"
}

variable "disk_size_gb" {
    description = "Size of the boot disk in GB"
    type        = number
    default     = 20
}

variable "instance_zone" {
    description = "Zone for the instance"
    type        = string
    default     = "ru-central1-a"
}

variable "platform_id" {
    description = "Platform ID"
    type        = string
    default     = "standard-v3"
}

variable "network_zones" {
    description = "List of availability zones for network"
    type        = list(string)
    default     = ["ru-central1-a", "ru-central1-b", "ru-central1-d"]
}

variable "preemptible" {
    description = "Create a preemptible instance"
    type        = bool
    default     = false
}

variable "ssh_user" {
  description = "SSH user name"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}