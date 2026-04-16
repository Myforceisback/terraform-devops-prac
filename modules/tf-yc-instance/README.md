# Yandex Cloud VM Module (Terraform)

Этот Terraform-модуль создаёт виртуальную машину (**Compute Instance**) в Yandex Cloud с гибкими настройками ресурсов, образа, сети и SSH-доступа.

Модуль позволяет быстро запускать ВМ с нужными параметрами, включая CPU, RAM, диск, NAT, зону доступности и предсозданные SSH-ключи.

---

## Возможности

- Создание виртуальной машины в Yandex Cloud.
- Настройка:
  - имени ВМ;
  - CPU и памяти;
  - образа и размера загрузочного диска;
  - подсети и NAT;
  - зоны (AZ);
  - preemptible-режима;
  - SSH-доступа.
- Вывод всех ключевых данных созданной ВМ (IP-адреса, ID, имя, зона).

---

## Требования

- **Terraform ≥ 1.0**
- Провайдер Yandex Cloud:

```hcl
terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.87.0"
    }
  }
}
```

---

## Входные переменные

### Основные параметры
| Переменная | Описание | Тип | Значение по умолчанию |
|-----------|----------|-----|------------------------|
| `vm_name` | Имя виртуальной машины | string | `"chapter5-lesson2-std-043-29"` |
| `cpu_cores` | Количество CPU | number | 2 |
| `memory_gb` | RAM в ГБ | number | 2 |
| `image_id` | ID образа ОС | string | `"fd8qa5pcd0l7123dpvhc"` |
| `disk_size_gb` | Размер загрузочного диска | number | 20 |

### Сеть
| Переменная | Описание | Тип | Значение |
|-----------|----------|-----|----------|
| `subnet_id` | ID подсети | string | `"e9bjp6kto1me4ps3f3ko"` |
| `enable_nat` | Включить NAT | bool | true |
| `zone` | Зона доступности | string | `"ru-central1-a"` |

### SSH
| Переменная | Описание | Тип | Значение |
|-----------|----------|-----|----------|
| `ssh_user` | Имя пользователя | string | `"ubuntu"` |
| `ssh_public_key_path` | Путь к публичному SSH-ключу | string | `"~/.ssh/id_rsa.pub"` |

### Дополнительно
| Переменная | Описание | Тип | По умолчанию |
|-----------|----------|-----|-------------|
| `platform_id` | Тип платформы | string | `"standard-v1"` |
| `preemptible` | Прерываемая ВМ | bool | false |

---

## Создаваемые ресурсы

Модуль создаёт:

- `yandex_compute_instance.vm-1` — виртуальную машину с указанными параметрами.

---

## Выходные данные

| Output | Описание |
|--------|----------|
| `instance_id` | ID созданной ВМ |
| `instance_name` | Имя ВМ |
| `zone` | Зона развертывания |
| `ip_address` | Внутренний IP |
| `external_ip` | Публичный IP (если NAT включён) |

---

## Пример использования

```hcl
module "yc_vm" {
  source = "./modules/yc-vm"

  vm_name     = "my-app"
  cpu_cores   = 2
  memory_gb   = 4
  disk_size_gb = 30

  subnet_id = "e9bjp6kto1me4ps3f3ko"
  enable_nat = true

  ssh_user             = "ubuntu"
  ssh_public_key_path  = "~/.ssh/id_rsa.pub"
}
```

---

## Примечания

- Убедитесь, что:
  - указанный `subnet_id` существует в выбранной зоне;
  - путь к SSH-ключу корректен;
  - образ (`image_id`) доступен в каталоге.
- При включённом `preemptible = true` ВМ может автоматически отключаться.

---