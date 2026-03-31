output "project_name" {
  description = "Configured project name."
  value       = var.project_name
}

output "environment" {
  description = "Configured deployment environment."
  value       = var.environment
}

output "project_tags" {
  description = "Common tags derived from project inputs."
  value       = local.project_tags
}

output "resource_group_name" {
  description = "Azure resource group name."
  value       = module.resource_group.name
}

output "linux_web_app_default_hostname" {
  description = "Default hostname of the Linux Web App."
  value       = module.app.linux_web_app_default_hostname
}

output "postgresql_server_fqdn" {
  description = "FQDN of the Azure PostgreSQL Flexible Server."
  value       = module.sql.server_fqdn
}

output "storage_account_name" {
  description = "Azure Storage Account name."
  value       = module.storage.storage_account_name
}

output "storage_container_name" {
  description = "Azure Storage container name."
  value       = module.storage.storage_container_name
}
