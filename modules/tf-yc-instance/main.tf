resource "yandex_compute_instance" "vm-1" {
    name        = var.vm_name
    platform_id = var.platform_id
    zone        = var.zone

    # Конфигурация ресурсов:
    # количество процессоров и оперативной памяти
    resources {
        cores  = var.cpu_cores
        memory = var.memory_gb
    }

    # Загрузочный диск:
    # здесь указывается образ операционной системы
    # для новой виртуальной машины
    boot_disk {
        initialize_params {
            image_id = var.image_id
            size     = var.disk_size_gb
        }
    }

    # Сетевой интерфейс:
    # нужно указать идентификатор подсети, к которой будет подключена ВМ
    network_interface {
        subnet_id = var.subnet_id
        nat       = var.enable_nat
    }

    scheduling_policy {
        preemptible = var.preemptible
    }

    # Метаданные машины:
    # здесь можно указать скрипт, который запустится при создании ВМ
    # или список SSH-ключей для доступа на ВМ
    metadata = {
        ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
    }
}