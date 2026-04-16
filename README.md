# Yandex Cloud Infrastructure (Network + VM) — Terraform Project

Этот Terraform-проект разворачивает базовую инфраструктуру в **Yandex Cloud**:

- создаёт виртуальную сеть и подсети в нескольких зонах (через модуль `tf-yc-network`);
- создаёт виртуальную машину (через модуль `tf-yc-instance`);
- автоматически выбирает подходящую подсеть для ВМ;
- настраивает SSH-доступ;
- выводит IP-адреса и готовую SSH-команду.

---

## Структура проекта

```
.
├── main.tf            # Основная конфигурация с модулями
├── variables.tf       # Все входные переменные
├── outputs.tf         # Выходные переменные
└── modules/
    ├── tf-yc-network/ # Модуль сети
    └── tf-yc-instance/ # Модуль виртуальной машины
```

---

## Требования

- Terraform **>= 1.0**
- Провайдер Yandex Cloud **>= 0.87.0**
- Аккаунт с доступом к указанному облаку и каталогу
- Подготовленный SSH-ключ (по умолчанию: `~/.ssh/id_rsa.pub`)

---

## Подключаемые модули

### Модуль `tf-yc-network`
Создаёт сеть и подсети в зонах, указанных в переменной `network_zones`.  
Возвращает карту подсетей: `zone → subnet_id`.

### Модуль `tf-yc-instance`
Создаёт виртуальную машину с заданными параметрами и подключает её к подсети из модуля сети.

---

## Входные переменные

### Yandex Cloud
| Переменная | Описание | Тип | Значение по умолчанию |
|-----------|----------|-----|------------------------|
| `cloud_id` | ID облака | string | `b1g3jddf4nv5e9okle7p` |
| `folder_id` | ID каталога | string | `b1g2ip64b6h7qh4d6tfl` |
| `instance_zone` | Зона размещения ВМ | string | `ru-central1-a` |

### Виртуальная машина
| Переменная | Описание | Тип | Default |
|-----------|----------|-----|---------|
| `vm_name` | Имя ВМ | string | `chapter5-lesson2-std-043-29` |
| `cpu_cores` | CPU | number | 2 |
| `memory_gb` | RAM (GB) | number | 2 |
| `image_id` | ID образа | string | `fd8qa5pcd0l7123dpvhc` |
| `disk_size_gb` | Размер диска | number | 20 |
| `platform_id` | Платформа | string | `standard-v3` |
| `preemptible` | Прерываемая ВМ | bool | false |

### Сеть
| Переменная | Описание | Тип | Default |
|-----------|----------|-----|---------|
| `network_zones` | Список зон, где создаются подсети | list(string) | `["ru-central1-a","ru-central1-b","ru-central1-d"]` |

### SSH
| Переменная | Описание | Тип | Default |
|-----------|----------|-----|---------|
| `ssh_user` | Пользователь | string | `ubuntu` |
| `ssh_public_key_path` | Путь к SSH-ключу | string | `~/.ssh/id_rsa.pub` |

---

## Провайдер

```hcl
provider "yandex" {
  token     = "YOUR_TOKEN"
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.instance_zone
}
```

**Важно:** не храните реальные токены в репозиториях.  
Используйте переменные окружения:

```
export YC_TOKEN=...
export TF_VAR_token=$YC_TOKEN
```

---

## Создаваемые ресурсы

### Через модуль `network`
- VPC-сеть
- Подсети в разных зонах
- Выход: `subnet_ids = { zone → subnet_id }`

### Через модуль `instance`
- Виртуальная машина Yandex Compute Instance
- Диск, сеть, SSH-доступ, NAT
- Связка с подсетью:  
  ```hcl
  subnet_id = module.network.subnet_ids[var.instance_zone]
  ```

---

## Выходные данные

| Output | Описание |
|--------|----------|
| `instance_details` | Полная информация о созданной ВМ |
| `ssh_connection_command` | Готовая SSH-команда |

Пример:

```sh
ssh ubuntu@51.250.x.x
```

---

## Пример запуска

1. Инициализация:
```sh
terraform init
```

2. Просмотр плана:
```sh
terraform plan
```

3. Применение:
```sh
terraform apply
```

4. Подключение к ВМ:
```sh
ssh ubuntu@<external-ip>
```

---

## Примечания

- Подсети автоматически сопоставляются с зоной ВМ.
- Если зона ВМ отсутствует в `network_zones`, будет ошибка.

---

