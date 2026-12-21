terraform {
  backend "azurerm" {
    resource_group_name = "group_laboratorio1"
    storage_account_name = "tfstatelab1"
    container_name = "tf-state"
    key = "terraform_state"
  }
}
