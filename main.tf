module "network" {
    source        = "./modules/tf-yc-network"

    folder_id     = var.folder_id
    network_zones = var.network_zones
}

module "instance" {
    source          = "./modules/tf-yc-instance"

    vm_name         = var.vm_name
    cpu_cores       = var.cpu_cores
    memory_gb       = var.memory_gb
    image_id        = var.image_id
    disk_size_gb    = var.disk_size_gb
    zone            = var.instance_zone
    platform_id     = var.platform_id
    subnet_id       = module.network.subnet_ids[var.instance_zone]
    preemptible     = var.preemptible
}