variable "subnet_name" {
  type = string
  default = "subnet_karan"
}

variable "rg_name" {
  type = string
  default = "rg_karan"

}

variable "vnet_name" {
  type = string
  default = "vnet_karan"
}

variable "address_prefixes" {
  type = list(string)
  default = ["10.0.1.0/24"]
}

variable "delegation_name" {
    type    = string
    default = "Microsoft.ContainerInstance/containerGroups"
}

variable "delegation_actions" {
    type    = list(string)
    default = [
        "Microsoft.Network/virtualNetworks/subnets/join/action",
        "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action"
    ]
}

variable "enable_delegation" {
    type    = bool
    default = false
}