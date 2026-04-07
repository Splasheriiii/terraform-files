#-----------------------------------------------------------------#
terraform {                                                       # корень конфигурации
  required_providers {                                            # провайдеры
    proxmox = {                                                   # Proxmox
      source  = "Telmate/proxmox"                                 # источник
      version = ">=1.0.0"                                         # версия
    }                                                             # 1.0.0 из папки plugins
  }                                                               # 
}                                                                 # 
#-----------------------------------------------------------------#
provider "proxmox" {                                              # подключение к Proxmox  
  pm_tls_insecure = true                                          # сертификат недостоверен
  pm_api_url      = "https://localhost:8006/api2/json"            # адрес
  pm_user         = "root@pam"                                    # пользователь
  pm_password     = var.pm_pass                                   # пароль
}                                                                 #
#-----------------------------------------------------------------#
resource "proxmox_vm_qemu" "lab-11" {                             # настройки ВМ
  vmid             = 123                                          # id создаваемой ВМ
  name             = "lab-11"                                     # имя создаваемой ВМ
  target_node      = "lr"                                         # нода Proxmox
  agent            = 1                                            # ?
  memory           = 2048                                         # ОЗУ
  boot             = "order=scsi0"                                # диск с ОС
  clone            = var.pm_template                              # клонируемый шаблон
  full_clone       = true                                         # полное клонирование
  scsihw           = "virtio-scsi-single"                         # ?
  vm_state         = "stopped"                                    # не запускать
  automatic_reboot = true                                         # ?
  cicustom         = "vendor=local:snippets/qemu-guest-agent.yml" # путь к скрипту
  ciupgrade        = true                                         # выполнить скрипт
  nameserver       = ""                                           # ?
  ipconfig0        = "ip=192.168.0.180/24,gw=192.168.0.1"         # ip адрес и шлюз
  skip_ipv6        = true                                         # не настраивать ipv6
  ciuser           = "ivan"                                       # пользователь
  cipassword       = var.ci_pass                                  # пароль
  serial {                                                        # серийный порт
    id = 0                                                        # 
  }                                                               # 
  cpu {                                                           # 
    cores = 2                                                     # ядра процессора
  }                                                               # 
  disks {                                                         # диски
    scsi {                                                        # 
      scsi0 {                                                     # имя диска
        disk {                                                    # 
          storage = "local-lvm"                                   # хранилище Proxmox
          size    = "2G"                                          # выделить 2 Gb
        }                                                         # 
      }                                                           # 
    }                                                             # 
    ide {                                                         # ?
      ide2 {                                                      # ?
        cloudinit {                                               # ?
          storage = "local-lvm"                                   # ?
        }                                                         # ?
      }                                                           # ?
    }                                                             # ?
  }                                                               # 
  network {                                                       # сеть
    id     = 0                                                    # № интерфейса
    bridge = "vmbr0"                                              # тип моста к Proxmox
    model  = "virtio"                                             # 
  }                                                               # 
}                                                                 # 
#-----------------------------------------------------------------#