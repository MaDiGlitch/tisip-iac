output "resource_group_name" {
  description = "Navnet på ressursgruppen i Azure"
  value       = azurerm_resource_group.main.name
}
output "vm_public_ip" {
  description = "Offentlig IP-adresse til VM-en"
  value       = azurerm_public_ip.main.ip_address
}