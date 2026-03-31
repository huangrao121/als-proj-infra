output "server_id" {
  description = "Azure PostgreSQL Flexible Server ID."
  value       = azurerm_postgresql_flexible_server.this.id
}

output "server_fqdn" {
  description = "FQDN of the Azure PostgreSQL Flexible Server."
  value       = azurerm_postgresql_flexible_server.this.fqdn
}

output "database_name" {
  description = "Azure PostgreSQL database name."
  value       = azurerm_postgresql_flexible_server_database.this.name
}
