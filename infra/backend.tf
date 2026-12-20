terraform {
  backend "azurerm" {
    use_azuread_auth = true
    use_cli = true
    storage_account_name = "sttfrecuks089037a5"
    container_name = "tfstate"
    key = "terraform.tfstate"
  }
}