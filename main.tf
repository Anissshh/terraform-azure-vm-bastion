module "azurerm_resource_group" {
  source = "./azurerm_resource_group"
  rgs    = var.rgs
}

module "azurerm_virtual_network" {
  depends_on = [module.azurerm_resource_group]
  source     = "./azurerm_virtual_network"
  vnets      = var.vnets
}

module "azurerm_subnet" {
  depends_on = [module.azurerm_virtual_network]
  source     = "./azurerm_subnet"

  subnets = var.subnets
}
module "azurerm_nsg" {
  depends_on = [module.azurerm_subnet]
  source     = "./azurerm_nsg"
  nsgs       = var.nsgs
}

module "azurerm_virtual_machine" {
  depends_on = [module.azurerm_nsg, module.azurerm_subnet]
  source     = "./azurerm_virtual_machine"
  nics       = var.nics
  vms        = var.vms
  linux_vms  = var.linux_vms
  subnet_ids = module.azurerm_subnet.subnet_ids
}


