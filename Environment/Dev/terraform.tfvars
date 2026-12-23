Resource_groups = {
  rg1 = {
    name     = "Nextops-dev-rg"
    location = "Central India"
  }
}

Vnets = {
  vnet1 = {
    name                = "Nextops-dev-vnet"
    resource_group_name = "Nextops-dev-rg"
    location            = "Central India"
    address_space       = ["10.10.0.0/16"]
  }
}

Subnets = {
  subnet1 = {
    name                 = "vm-frontend-subnet"
    resource_group_name  = "Nextops-dev-rg"
    virtual_network_name = "Nextops-dev-vnet"
    address_prefixes     = ["10.10.1.0/24"]
  }
}


Virtual_machines = {
  vm1 = {
    name                 = "Nextops-dev-vm"
    resource_group_name  = "Nextops-dev-rg"
    location             = "Central India"
    vm_size              = "Standard_B2ts_v2"
    subnet_name          = "vm-frontend-subnet"
    virtual_network_name = "Nextops-dev-vnet"
    nic_name             = "Nextops-dev-nic"
    admin_username       = "azureuser"
    admin_password       = "P@ssw0rd1234!"
  }
}