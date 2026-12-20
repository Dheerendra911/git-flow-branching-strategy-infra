module "resource_group" {
  source = "../../module/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]

  source = "../../module/azurerm_Virtual_network"
  vnets  = var.vnets
}

module "subnet" {
  depends_on = [module.virtual_network]

  source  = "../../module/azurerm_Subnet"
  subnets = var.subnets
}

module "network_security_group" {
  depends_on = [module.subnet]

  source = "../../module/azurerm_network_security_group"
  nsgs = {
    for key, value in var.nsgs :
    key => merge(value, {
      subnet_id = module.subnet.subnet_ids[value.subnet_key]
    })
  }

}

module "virtual_machine" {
  depends_on = [module.subnet]

  source = "../../module/azurerm_virtual_machine"
  vms = {
    for key, value in var.vms :
    key => merge(value, {
      subnet_id      = module.subnet.subnet_ids[value.subnet_key]
      admin_password = var.admin_password
    })
  }

}
