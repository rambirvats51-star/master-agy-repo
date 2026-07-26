data "azurerm_subnet" "bastion_subnet" {
  for_each             = { for k, v in var.BASTIONS : k => v if lookup(v, "subnet_id", null) == null }
  name                 = lookup(each.value, "subnet_name", "AzureBastionSubnet")
  virtual_network_name = lookup(each.value, "virtual_network_name", null)
  resource_group_name  = each.value.resource_group_name
}

