resource "azurerm_lb" "lb" {
  for_each            = var.LBS
  name                = each.value.lb_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = lookup(each.value, "sku", "Standard")

  frontend_ip_configuration {
    name                 = lookup(each.value, "frontend_ip_name", "PublicIPAddress")
    public_ip_address_id = data.azurerm_public_ip.lb_pip[each.key].id
  }
}

resource "azurerm_lb_backend_address_pool" "backend_pool" {
  for_each        = var.LBS
  name            = lookup(each.value, "backend_pool_name", "BackEndAddressPool")
  loadbalancer_id = azurerm_lb.lb[each.key].id
}

resource "azurerm_lb_probe" "hp" {
  for_each        = var.LBS
  name            = lookup(each.value, "probe_name", "http-probe")
  loadbalancer_id = azurerm_lb.lb[each.key].id
  port            = lookup(each.value, "probe_port", 80)
  protocol        = lookup(each.value, "probe_protocol", "Tcp")
  request_path    = lookup(each.value, "probe_protocol", "Tcp") == "Http" || lookup(each.value, "probe_protocol", "Tcp") == "Https" ? lookup(each.value, "probe_path", "/") : null
}

resource "azurerm_lb_rule" "rule" {
  for_each                       = var.LBS
  name                           = lookup(each.value, "rule_name", "LBRule")
  loadbalancer_id                = azurerm_lb.lb[each.key].id
  protocol                       = lookup(each.value, "rule_protocol", "Tcp")
  frontend_port                  = lookup(each.value, "frontend_port", 80)
  backend_port                   = lookup(each.value, "backend_port", 80)
  frontend_ip_configuration_name = lookup(each.value, "frontend_ip_name", "PublicIPAddress")
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.backend_pool[each.key].id]
  probe_id                       = azurerm_lb_probe.hp[each.key].id
}

resource "azurerm_network_interface_backend_address_pool_association" "nic_assoc" {
  for_each                = { for assoc in local.nic_associations : assoc.id => assoc }
  network_interface_id    = data.azurerm_network_interface.lb_nic[each.key].id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend_pool[each.value.lb_key].id
}
