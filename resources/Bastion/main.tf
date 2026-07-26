resource "azurerm_public_ip" "pip" {
  for_each            = { for k, v in var.BASTIONS : k => v if lookup(v, "public_ip_address_id", null) == null && lookup(v, "public_ip_name", null) != null }
  name                = each.value.public_ip_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = lookup(each.value, "allocation_method", "Static")
  sku                 = lookup(each.value, "sku", "Standard")
  tags                = lookup(each.value, "tags", null)
}

resource "azurerm_bastion_host" "bastion" {
  for_each = var.BASTIONS

  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = lookup(each.value, "sku", "Standard")
  scale_units         = lookup(each.value, "scale_units", 2)
  tags                = lookup(each.value, "tags", null)

  ip_configuration {
    name                 = lookup(each.value, "ip_config_name", "configuration")
    subnet_id            = lookup(each.value, "subnet_id", try(data.azurerm_subnet.bastion_subnet[each.key].id, null))
    public_ip_address_id = lookup(each.value, "public_ip_address_id", try(azurerm_public_ip.pip[each.key].id, null))
  }
}