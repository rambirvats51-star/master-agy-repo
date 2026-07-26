output "bastion_hosts" {
  description = "Map of Azure Bastion Host resources"
  value       = azurerm_bastion_host.bastion
}

output "bastion_public_ips" {
  description = "Map of Public IP resources created for Azure Bastion Hosts"
  value       = azurerm_public_ip.pip
}
