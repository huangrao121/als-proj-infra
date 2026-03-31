output "service_plan_id" {
  description = "Azure App Service plan ID."
  value       = azurerm_service_plan.this.id
}

output "linux_web_app_name" {
  description = "Azure Linux Web App name."
  value       = azurerm_linux_web_app.this.name
}

output "linux_web_app_default_hostname" {
  description = "Default hostname of the Linux Web App."
  value       = azurerm_linux_web_app.this.default_hostname
}
