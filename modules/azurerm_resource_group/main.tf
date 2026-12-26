variable "c_resource_group" {}

resource "azurerm_resource_group" "child-RG" {
for_each = var.c_resource_group
name = each.value.name
location = each.value.location
}