variable "location" {
    description = "Azure deployment region"
    type = string
    default = "uksouth"
}

variable "backend_rg_name" {
    description = "Resource group for terraform backend"
    type = string
}

variable "workload_rg_name" {
    description = "Resource group for workload infrastructure"
    type = string
}

variable "sa_name" {
    description = "Globally unique backend storage account name"
    type = string

    validation {
        condition = can(
            regex("^[a-z0-9]{3,24}$", var.sa_name)
        )
        error_message = "Storage account name must be 3-24 lowercase letters or numbers."
    }
}

variable "container_name" {
    description = "Terraform state container"
    type = string
    default = "tfstate"
}

variable "operator_object_id" {
    description = "Microsoft Entra ID of the authorized lab operator"
    type = string
}

