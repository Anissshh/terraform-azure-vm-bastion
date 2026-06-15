resource "azurerm_network_interface" "nics" {
  for_each            = var.nics
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_name]
    private_ip_address_allocation = "Dynamic"
  }
}
resource "azurerm_windows_virtual_machine" "vms" {
    for_each = var.vms
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  size                = each.value.size

  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password

  network_interface_ids = [
  for nic_name in each.value.nic_names : azurerm_network_interface.nics[nic_name].id
]

  os_disk {
  name                 = "${each.value.name}-osdisk"
  caching              = "ReadWrite"
  storage_account_type = "Standard_LRS"
}

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2019-Datacenter"
    version   = "latest"
  }
}

resource "azurerm_linux_virtual_machine" "vms_linux" {
  for_each            = var.linux_vms
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  size                = each.value.size

  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password
  
   disable_password_authentication = false

  network_interface_ids = [
    for nic_name in each.value.nic_names : azurerm_network_interface.nics[nic_name].id
  ]

  os_disk {
    name                 = "${each.value.name}-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

source_image_reference {
  publisher = "Canonical"
  offer     = "ubuntu-24_04-lts"
  sku       = "ubuntu-pro"
  version   = "latest"
}

}