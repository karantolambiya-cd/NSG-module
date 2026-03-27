variable "vm_name" {
  type = string
}

variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

variable "nic_name" {
  type = string
}

variable "ip_config_name" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "private_ip_allocation" {
  type    = string
  default = "Dynamic"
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

variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnet_name" {
  type = string
}

variable "address_prefixes" {
  type = list(string)
}
