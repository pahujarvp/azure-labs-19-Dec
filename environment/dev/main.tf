resource "azurerm_resource_group" "brg" {
  for_each = var.parentrg
  name     = each.value.name
  location = each.value.location
}

resource "azurerm_virtual_network" "bvnet" {
  depends_on          = [azurerm_resource_group.brg]
  for_each            = var.parentvnet
  name                = each.value.name
  location            = azurerm_resource_group.brg[each.value.org_key].location
  resource_group_name = azurerm_resource_group.brg[each.value.org_key].name
  address_space       = each.value.address_space
}

resource "azurerm_subnet" "bsnet" {
  depends_on           = [azurerm_resource_group.brg, azurerm_virtual_network.bvnet]
  for_each             = var.parentsnet
  name                 = each.value.name
  resource_group_name  = azurerm_virtual_network.bvnet[each.value.ovnet_key].resource_group_name
  virtual_network_name = azurerm_virtual_network.bvnet[each.value.ovnet_key].name
  address_prefixes     = each.value.address_prefixes
}


resource "azurerm_network_interface" "bnic" {
for_each = var.parentvmnic
  name                = each.value.name
  location            = azurerm_virtual_network.bvnet[each.value.ovnet_key].location
  resource_group_name = azurerm_virtual_network.bvnet[each.value.ovnet_key].resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.bsnet[each.value.osnet_key].id
    private_ip_address_allocation = "Dynamic"
  }
}
