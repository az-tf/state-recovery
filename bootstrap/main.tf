locals {
  tags = {
    Environment = "dev"
  }
}


resource "azurerm_resource_group" "rg_backend"{
    name = var.backend_rg_name
    location = var.location
    tags = local.tags
}

resource "azurerm_resource_group" "rg_workload"{
    name = var.workload_rg_name
    location = var.location
    tags = local.tags
}

resource "azurerm_storage_account" "backend_sa" {
  name = var.sa_name
  resource_group_name = azurerm_resource_group.rg_backend.name
  location = azurerm_resource_group.rg_backend.location
  account_tier = "Standard"
  account_replication_type = "LRS"
  account_kind = "StorageV2"
  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  shared_access_key_enabled       = false
  allow_nested_items_to_be_public = false
  is_hns_enabled                  = false
  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 7
    }

    container_delete_retention_policy {
      days = 7
    }
  }

  tags = local.tags


}

resource "azurerm_storage_container" "state"{
    name = var.container_name
    storage_account_id = azurerm_storage_account.backend_sa.id
    container_access_type = "private"
}

resource "azurerm_role_assignment" "state_operator" {
    scope = azurerm_storage_container.state.id
    role_definition_name = "Storage Blob Data Contributor"
    principal_id         = var.operator_object_id
    principal_type       = "User"
}

resource "azurerm_role_assignment" "workload_operator" {
  scope                = azurerm_resource_group.rg_workload.id
  role_definition_name = "Network Contributor"
  principal_id         = var.operator_object_id
  principal_type       = "User"
}