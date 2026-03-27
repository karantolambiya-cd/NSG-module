output "vm_name" {
  value = module.vm.name
}

output "vm_id" {
    value = azurerm_linux_virtual_machine.example.id
}

output "nic_id" {
    value = azurerm_network_interface.example.id
}