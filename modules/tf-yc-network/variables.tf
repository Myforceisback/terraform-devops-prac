variable "folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
}

variable "network_zones" {
  description = "List of availability zones for subnets"
  type        = set(string)
  default     = ["ru-central1-a", "ru-central1-b", "ru-central1-c"]
}