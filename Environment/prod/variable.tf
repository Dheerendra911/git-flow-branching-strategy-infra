variable "rgs" {
  type = map(any)
}

variable "vnets" {
  type = map(any)
}

variable "subnets" {
  type = map(any)
}

variable "nsgs" {
  type = map(any)
}

variable "vms" {
  type = map(any)
}

variable "admin_password" {
  type      = string
  sensitive = true
}
