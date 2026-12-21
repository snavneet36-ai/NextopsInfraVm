module "Resource_groups" {
  source          = "../../Module/Resource-group"
  resource_groups = var.Resource_groups
}

module "Vnet" {
  depends_on       = [module.Resource_groups]
  source           = "../../Module/Vnet"
  virtual_networks = var.Vnets
}

module "Subnet" {
  depends_on = [module.Resource_groups, module.Vnet]
  source     = "../../Module/Subnet"
  subnets    = var.Subnets
}

module "Virtual_machines" {
  depends_on       = [module.Resource_groups, module.Vnet, module.Subnet]
  source           = "../../Module/Virtual-Machine"
  virtual_machines = var.Virtual_machines
}

