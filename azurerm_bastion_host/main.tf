
# Public IP for Bastion
resource "azurerm_public_ip" "bastion" {
  name                = "bastion-pip"
  location            = "centralindia"
  resource_group_name = "server1"
  allocation_method   = "Static"
  sku                 = "Standard"
}
# Bastion Host
resource "azurerm_bastion_host" "bastion" {
  name                = "bastion-host"
  location            = "centralindia"
  resource_group_name = "server1"

  ip_configuration {
    name                 = "bastion-ipcfg"
    subnet_id            = azurerm_subnet.bastion["bastion"].id
    public_ip_address_id = azurerm_public_ip.bastion.id
  }
}