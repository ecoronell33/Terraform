# Creacion de grupo de recursos
resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-resources"
  location = "East US 2"
}
