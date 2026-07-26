data "azurerm_subnet" "subnet" {
  for_each             = var.vm
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_public_ip" "pip" {
  for_each            = { for k, v in var.vm : k => v if lookup(v, "pip_name", null) != null }
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}
