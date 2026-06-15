variable "rgs" {
  description = "Map of resource groups"
  type = map(object({
    name     = string
    location = string
  }))
}
variable "vnets" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)
  }))
}

variable "subnets" {
}
variable "nsgs" {
}

variable "nics" {}

variable "vms" {
}
variable "linux_vms" {
}