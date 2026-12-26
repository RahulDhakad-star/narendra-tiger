resource "azurerm_resource_group" "rgs" {
    name = "rg-terraform"
    location = "East US"
  
}
resource "azurerm_virtual_network" "vnet" {
    name                = "vnet-terraform"
    address_space       = ["10.20.0.0/16"]
    location            = "East US"
    resource_group_name = "rg-terraform"
}