resource "azurerm_virtual_network" "vnet"{
    name = var.vnet_name
    resource_group_name = var.infra_rg_name
    location = var.location
    address_space = var.address_space
    tags = {
        Environment = "dev"
    }
}
