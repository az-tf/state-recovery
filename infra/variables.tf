variable "vnet_name"{
    description = "Sample infra to test backend"
    type = string
}

variable "location"{
    description = "Location for infra"
    type = string
    default = "uksouth"
}

variable "infra_rg_name" {
  description = "Resource group name for sample infra"
  type = string
  
}

variable "address_space" {
  description = "Virtual network address space"
  type = list(string)
}