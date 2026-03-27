variable "nsg_name" {
  type = string
  default = "nsg_karan"
}

variable "rg_name" {
  type = string
  default = "rg_karan"
}

variable "location" {
  type = string
  default = "Central US"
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