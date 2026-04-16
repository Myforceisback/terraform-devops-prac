# Yandex Cloud Default Network Info (Terraform Module)

Этот Terraform-модуль получает информацию о **default network** и связанных с ней **default subnets** в Yandex Cloud.  
Модуль не создаёт ресурсы, а только читает существующие с помощью `data`-источников.

## Возможности

- Получение ID и имени default-сети.
- Получение информации о подсетях в разных зонах:
  - ID
  - Имя
  - Зона
  - CIDR

## Структура

Модуль использует:
- `data.yandex_vpc_network.default` — данные default-сети.
- `data.yandex_vpc_subnet.subnets` — подсети в выбранных зонах.

Все данные возвращаются через удобные выходные переменные.

---

## Требования

- Terraform >= **1.0**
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

### `folder_id` (обязательная)
ID каталога Yandex Cloud, в котором находится default-сеть.

### `network_zones`  
Список зон, для которых будут получены default-подсети.  
По умолчанию:

```hcl
["ru-central1-a", "ru-central1-b", "ru-central1-c"]
```

---

## Выходные переменные

| Output          | Описание |
|-----------------|----------|
| `network_id`    | ID default-сети |
| `network_name`  | Имя default-сети |
| `subnet_ids`    | Map: зона → ID подсети |
| `subnet_names`  | Map: зона → имя подсети |
| `zone_subnets`  | Полная информация по подсетям в каждой зоне |

Пример структуры `zone_subnets`:

```hcl
zone_subnets = {
  "ru-central1-a" = {
    id   = "..." 
    name = "default-ru-central1-a"
    zone = "ru-central1-a"
    cidr = "10.0.0.0/24"
  }
}
```

---

## Пример использования

```hcl
module "yc_default_network" {
  source = "./modules/default-network"

  folder_id     = "your-folder-id"
  network_zones = ["ru-central1-a", "ru-central1-b"]
}

output "subnets" {
  value = module.yc_default_network.zone_subnets
}
```

---

## Примечания

- В модуле предполагается существование сети `default` и подсетей `default-<zone>` в указанном каталоге.
- Если default-сети или default-подсетей нет — модуль вызовет ошибку.
