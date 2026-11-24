output "resource_group_name" {
    description = "Navnet på ressursgruppen i Azure"
    value = azurerm_resource_group.rg-sa.name
}