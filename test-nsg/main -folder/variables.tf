# Resource Group
variable "rg_name" {
  type = string
    default = "rg_karan"
}

variable "location" {
  type = string
  default = "Central US"
}

# VNet
variable "vnet_name" {
  type = string
  default = "vnet_karan"
}

variable "address_space" {
  type = list(string)
  default = [ "10.0.0.0/16" ]
}

# Subnet
variable "subnet_name" {
  type = string
}

variable "security_rules" {
    type = list(object({
        name                       = string
        priority                   = number
        direction                  = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_port_range     = string
        source_address_prefix      = string
        destination_address_prefix = string
    }))
}

variable "address_prefixes" {
  type = list(string)
  default = ["10.0.1.0/24"]
}

# NSG
variable "nsg_name" {
  type = string
  default = "nsg_karan"
}


# VM
variable "vm_name" {
  type = string
  default = "vm_karan"
}

variable "vm_size" {
  type = string
  default = "Standard_DS1_v2"
}

variable "admin_username" {
  type = string
  default = "azureuser"
}

variable "ssh_public_key" {
  type = string
  default = ""
}

variable "storage_account_type" {
  type    = string
  default = "Standard_LRS"
}

variable "publisher" {
  type    = string
  default = "Canonical"
}

variable "offer" {
  type    = string
  default = "0001-com-ubuntu-server-jammy"
}

variable "sku" {
  type    = string
  default = "22_04-lts"
}

# variable "version" {
#   type    = string
#   default = "latest"
# }