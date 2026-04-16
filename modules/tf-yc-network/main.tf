data "yandex_vpc_network" "default" {
    folder_id = var.folder_id
    name      = "default"
}

data "yandex_vpc_subnet" "subnets" {
    for_each  = var.network_zones

    folder_id = var.folder_id
    name      = "default-${each.value}"
}