output "network_id" {
  description = "ID of the default network"
  value       = data.yandex_vpc_network.default.id
}

output "network_name" {
  description = "Name of the default network"
  value       = data.yandex_vpc_network.default.name
}

output "subnet_ids" {
  description = "Map of subnet IDs by zone"
  value = {
    for zone, subnet in data.yandex_vpc_subnet.subnets :
    zone => subnet.id
  }
}

output "subnet_names" {
  description = "Map of subnet names by zone"
  value = {
    for zone, subnet in data.yandex_vpc_subnet.subnets :
    zone => subnet.name
  }
}

output "zone_subnets" {
  description = "Map with subnet details for each zone"
  value = {
    for zone, subnet in data.yandex_vpc_subnet.subnets :
    zone => {
      id   = subnet.id
      name = subnet.name
      zone = subnet.zone
      cidr = subnet.v4_cidr_blocks[0]
    }
  }
}