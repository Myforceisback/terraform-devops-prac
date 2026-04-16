# Default settings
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
  description = "Boot disk size in GB"
  type        = number
  default     = 20
}

variable "subnet_id" {
  description = "ID of the subnet"
  type        = string
  default     = "e9bjp6kto1me4ps3f3ko"
}

variable "enable_nat" {
  description = "Enable NAT for the instance"
  type        = bool
  default     = true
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

variable "zone" {
  description = "Yandex Cloud availability zone"
  type        = string
  default     = "ru-central1-a"
}

variable "platform_id" {
  description = "Platform ID (standard-v1, standard-v2, etc.)"
  type        = string
  default     = "standard-v1"
}

variable "preemptible" {
  description = "Create a preemptible instance"
  type        = bool
  default     = false
}
#=======================================================