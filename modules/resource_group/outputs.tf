output "name" {
  description = "Azure resource group name."
  value       = azurerm_resource_group.this.name
}

output "location" {
  description = "Azure resource group location."
  value       = azurerm_resource_group.this.location
}
