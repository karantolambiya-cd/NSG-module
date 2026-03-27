provider "azurerm" {
  features {} 
  
}

module "rg" {
  source   = "./modules/rg"

  rg_name  = var.rg_name
  rg_location = var.location
}

module "vnet" {
  source = "./modules/vnet"

  vnet_name     = var.vnet_name
  address_space = var.address_space
  location      = var.location
  rg_name       = module.rg.rg_name
}

module "subnet" {
  source = "./modules/subnet"

  subnet_name      = var.subnet_name
  rg_name          = module.rg.rg_name
  vnet_name        = module.vnet.vnet_name
  address_prefixes = var.address_prefixes
}

module "nsg" {
  source = "./modules/nsg"

  nsg_name  = var.nsg_name
  location  = var.location
  rg_name   = module.rg.rg_name
  security_rules = var.security_rules
  
}

resource "azurerm_subnet_network_security_group_association" "example" {
subnet_id                 = module.subnet.subnet_id
network_security_group_id = module.nsg.nsg_id
}

# module "vm" {
#   source = "./modules/vm"

#   vm_name       = var.vm_name
#   location      = var.location
#   rg_name       = module.rg.rg_name
#   vnet_name     = module.vnet.vnet_name
#   subnet_id     = module.subnet.subnet_id
#   admin_username = var.admin_username
#   ssh_public_key = var.ssh_public_key
#   vm_size       = var.vm_size
#   storage_account_type = var.storage_account_type
#   publisher     = var.publisher
#   offer        = var.offer
#   sku          = var.sku
#   ip_config_name = var.ip_config_name
#   private_ip_allocation = var.private_ip_allocation
# }