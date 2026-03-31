output "storage_account_name" {
  description = "Azure Storage Account name."
  value       = azurerm_storage_account.this.name
}

output "storage_container_name" {
  description = "Azure Storage container name."
  value       = azurerm_storage_container.this.name
}
