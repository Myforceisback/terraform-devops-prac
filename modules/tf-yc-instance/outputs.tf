output "instance_id" {
    description = "ID of the created instance"
    value       = yandex_compute_instance.vm-1.id
}

output "instance_name" {
    description = "Name of the created instance"
    value       = yandex_compute_instance.vm-1.name
}

output "zone" {
    description = "Zone where the instance create"
    value       = yandex_compute_instance.vm-1.zone
}

output "ip_address" {
    value       = yandex_compute_instance.vm-1.network_interface.0.ip_address
}

output "external_ip" {
    description = "External IP address of the instance"
    value       = yandex_compute_instance.vm-1.network_interface.0.nat_ip_address
}