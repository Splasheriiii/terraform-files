variable pm_pass {
  description = "пароль Proxmox"
  type        = string
}
variable ci_pass {
  description = "пароль ВМ"
  type        = string
}
variable pm_template {
  description = "шаблон ВМ"
  type        = string
  default = "ubuntu24-min-cloud"
}