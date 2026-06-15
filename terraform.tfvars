rgs = {
  rg1 = {
    name     = "server1"
    location = "centralindia"
  }

  rg2 = {
    name = "server2"
  location = "westeurope" }

  rg3 = {
    name = "server3"
  location = "westeurope" }
}

vnets = {
  Vnet1 = {
    name                = "vnet-rg-1"
    resource_group_name = "server1"
    location            = "centralindia"
    address_space       = ["10.0.0.0/16"]
  }
  Vnet2 = {
    name                = "vnet-rg-2"
    resource_group_name = "server2"
    location            = "westeurope"
    address_space       = ["10.1.0.0/16"]
  }
  Vnet3 = {
    name                = "vnet-rg-3"
    resource_group_name = "server3"
    location            = "westeurope"
    address_space       = ["10.2.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "server1-subnet1"
    resource_group_name  = "server1"
    virtual_network_name = "vnet-rg-1"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "server1-subnet2"
    resource_group_name  = "server1"
    virtual_network_name = "vnet-rg-1"
    address_prefixes     = ["10.0.2.0/24"]
  }
  subnet3 = {
    name                 = "server2-subnet1"
    resource_group_name  = "server2"
    virtual_network_name = "vnet-rg-2"
    address_prefixes     = ["10.1.1.0/24"]
  }
  subnet4 = {
    name                 = "server2-subnet2"
    resource_group_name  = "server2"
    virtual_network_name = "vnet-rg-2"
    address_prefixes     = ["10.1.2.0/24"]
  }
  subnet5 = {
    name                 = "server3-subnet1"
    resource_group_name  = "server3"
    virtual_network_name = "vnet-rg-3"
    address_prefixes     = ["10.2.1.0/24"]
  }
  subnet6 = {
    name                 = "server3-subnet2"
    resource_group_name  = "server3"
    virtual_network_name = "vnet-rg-3"
    address_prefixes     = ["10.2.2.0/24"]
  }
  bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "server1"
    virtual_network_name = "vnet-rg-1"
    address_prefixes     = ["10.0.7.0/27"]
  }
}

nsgs = {
  nsg1 = {
    name                = "server1-nsg"
    location            = "centralindia"
    resource_group_name = "server1"
  }

  nsg2 = {
    name                = "server2-nsg"
    location            = "westeurope"
    resource_group_name = "server2"
  }

  nsg3 = {
    name                = "server3-nsg"
    location            = "westeurope"
    resource_group_name = "server3"
  }
}

nics = {
  nic1 = { name = "nic1-server1"
    location            = "centralindia"
    resource_group_name = "server1"
    subnet_name         = "subnet1"
  }

  nic2 = { name = "nic2-server1"
    location            = "centralindia"
    resource_group_name = "server1"
    subnet_name         = "subnet2"
  }

  nic3 = { name = "nic1-server2"
    location            = "westeurope"
    resource_group_name = "server2"
    subnet_name         = "subnet3"
  }

  nic4 = { name = "nic2-server2"
    location            = "westeurope"
    resource_group_name = "server2"
    subnet_name         = "subnet4"
  }
  nic5 = { name = "nic1-server3"
    location            = "westeurope"
    resource_group_name = "server3"
    subnet_name         = "subnet5"
  }
  nic6 = { name = "nic2-server3"
    location            = "westeurope"
    resource_group_name = "server3"
    subnet_name         = "subnet6"
  }
}

vms = {
  vm1 = {
    name                = "win1-server1"
    location            = "centralindia"
    resource_group_name = "server1"
    size                = "Standard_D2s_v3"
    admin_username      = "azureuser"
    admin_password      = "Azurerm@6666"
    nic_names           = ["nic1"]

  }
  vm2 = {
    name                = "win2-server2"
    location            = "westeurope"
    resource_group_name = "server2"
    size                = "Standard_D2s_v3"
    admin_username      = "azureuser"
    admin_password      = "Azurerm@6666"
    nic_names           = ["nic3"]
  }
  vm3 = {
    name                = "win3-server3"
    location            = "westeurope"
    resource_group_name = "server3"
    size                = "Standard_D2s_v3"
    admin_username      = "azureuser"
    admin_password      = "Azurerm@6666"
    nic_names           = ["nic5"]
  }
}
linux_vms = {
  lvm1 = {
    name                = "linux1-server1"
    location            = "centralindia"
    resource_group_name = "server1"
    size                = "Standard_D2s_v3"
    admin_username      = "azureuser"
    admin_password      = "Linux@123!"
    nic_names           = ["nic2"]
  }

#   lvm2 = {
#     name                = "linux2-server2"
#     location            = "westeurope"
#     resource_group_name = "server2"
#     size                = "Standard_DS1_v2"
#     admin_username      = "azureuser"
#     admin_password      = "Linux@123!"
#     nic_names           = ["nic4"]
#   }

#   lvm3 = {
#     name                = "linux3-server3"
#     location            = "westeurope"
#     resource_group_name = "server3"
#     size                = "Standard_DS1_v2"
#     admin_username      = "azureuser"
#     admin_password      = "Linux@123!"
#     nic_names           = ["nic6"]
#   }
}
