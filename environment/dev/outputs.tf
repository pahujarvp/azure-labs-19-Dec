output "resource_group_id" {
  value = { for k, org in azurerm_resource_group.brg : k => org.id }
}

output "virtual_network_id" {
  value = { for k, ovnet in azurerm_virtual_network.bvnet : k => ovnet.id }
}

output "azurerm_subnet" {
  value = { for k, osnet in azurerm_subnet.bsnet : k => osnet.id }
}