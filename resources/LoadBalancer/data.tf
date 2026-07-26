data "azurerm_public_ip" "lb_pip" {
  for_each            = var.LBS
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}

locals {
  nic_associations = flatten([
    for lb_key, lb in var.LBS : [
      for nic_key, nic_name in lookup(lb, "backend_nics", []) : {
        id       = "${lb_key}-${nic_key}"
        lb_key   = lb_key
        nic_name = nic_name
        rg_name  = lb.resource_group_name
      }
    ]
  ])
}

data "azurerm_network_interface" "lb_nic" {
  for_each            = { for assoc in local.nic_associations : assoc.id => assoc }
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}
