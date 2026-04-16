output "instance_details" {
  description = "Complete details of the created instance"
  value = {
    id          = module.instance.instance_id
    name        = module.instance.instance_name
    external_ip = module.instance.external_ip
    zone        = module.instance.zone
  }
  sensitive = false
}

output "ssh_connection_command" {
  description = "SSH connection command to the instance"
  value       = "ssh ${var.ssh_user}@${module.instance.external_ip}"
}