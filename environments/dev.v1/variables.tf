variable "project_name" {
  description = "Project name used for tagging and naming."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "service_plan_name" {
  description = "Name of the Azure App Service plan."
  type        = string
}

variable "service_plan_sku_name" {
  description = "SKU for the Azure App Service plan."
  type        = string
  default     = "B1"
}

variable "linux_web_app_name" {
  description = "Name of the Azure Linux Web App."
  type        = string
}

variable "linux_web_app_always_on" {
  description = "Whether Always On is enabled for the Linux Web App."
  type        = bool
  default     = false
}

variable "linux_web_app_python_version" {
  description = "Python runtime version for the Linux Web App."
  type        = string
  default     = "3.11"
}

variable "linux_web_app_startup_command" {
  description = "Startup command for FastAPI on Linux Web App."
  type        = string
  default     = "bash startup.sh"
}

variable "docker_image_name" {
  description = "Docker image name for the Linux Web App."
  type        = string
  default     = ""
}

variable "docker_registry_url" {
  description = "Docker registry URL."
  type        = string
  default     = ""
}

variable "docker_registry_username" {
  description = "Docker registry username."
  type        = string
  default     = ""
}

variable "docker_registry_password" {
  description = "Docker registry password."
  type        = string
  default     = ""
  sensitive   = true
}

variable "postgresql_server_name" {
  description = "Globally unique name of the Azure PostgreSQL Flexible Server."
  type        = string
}

variable "postgresql_administrator_login" {
  description = "Administrator login for Azure PostgreSQL Flexible Server."
  type        = string
}

variable "postgresql_administrator_password" {
  description = "Administrator password for Azure PostgreSQL Flexible Server."
  type        = string
  sensitive   = true
}

variable "postgresql_database_name" {
  description = "Name of the Azure PostgreSQL database."
  type        = string
}

variable "postgresql_server_sku_name" {
  description = "SKU for the Azure PostgreSQL Flexible Server."
  type        = string
  default     = "B_Standard_B1ms"
}

variable "postgresql_server_storage_mb" {
  description = "Storage size in MB for Azure PostgreSQL Flexible Server."
  type        = number
  default     = 32768
}

variable "postgresql_server_version" {
  description = "PostgreSQL major version."
  type        = string
  default     = "15"
}

variable "postgresql_backup_retention_days" {
  description = "Backup retention period in days for PostgreSQL."
  type        = number
  default     = 7
}

variable "storage_account_name" {
  description = "Globally unique name of the Azure Storage Account."
  type        = string
}

variable "storage_account_tier" {
  description = "Storage account performance tier."
  type        = string
  default     = "Standard"
}

variable "storage_account_replication_type" {
  description = "Storage account replication type."
  type        = string
  default     = "LRS"
}

variable "storage_container_name" {
  description = "Name of the Azure Storage container."
  type        = string
}

variable "registry_name" {
  description = "Name of the Azure Container Registry."
  type        = string
}

variable "registry_sku" {
  description = "SKU for the Azure Container Registry."
  type        = string
  default     = "Basic"
}

variable "app_settings" {
  description = "Application settings for the Linux Web App."
  type        = map(string)
  default     = {}
}

variable "health_check_path" {
  description = "Health check path for the Linux Web App."
  type        = string
  default     = ""
}

variable "health_check_eviction_time_in_min" {
  description = "Health check eviction time in minutes."
  type        = number
  default     = null
}
