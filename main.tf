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

resource "azurerm_subnet" "subnets" {
    name                 = "subnet-terraform"
    virtual_network_name = azurerm_virtual_network.vnet.name
    resource_group_name  = "rg-terraform"
    address_prefixes     = ["10.20.1.0/24"]
}