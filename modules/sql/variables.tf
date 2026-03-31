variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "location" {
  description = "Azure region for PostgreSQL resources."
  type        = string
}

variable "server_name" {
  description = "Globally unique name of the Azure PostgreSQL Flexible Server."
  type        = string
}

variable "administrator_login" {
  description = "Administrator login for Azure PostgreSQL Flexible Server."
  type        = string
}

variable "administrator_password" {
  description = "Administrator password for Azure PostgreSQL Flexible Server."
  type        = string
  sensitive   = true
}

variable "database_name" {
  description = "Name of the Azure PostgreSQL database."
  type        = string
}

variable "server_version" {
  description = "PostgreSQL major version."
  type        = string
  default     = "15"
}

variable "server_sku_name" {
  description = "SKU name for Azure PostgreSQL Flexible Server."
  type        = string
  default     = "B_Standard_B1ms"
}

variable "server_storage_mb" {
  description = "Storage size in MB for Azure PostgreSQL Flexible Server."
  type        = number
  default     = 32768
}

variable "backup_retention_days" {
  description = "Backup retention period in days."
  type        = number
  default     = 7
}

variable "public_network_access_enabled" {
  description = "Whether public network access is enabled for the PostgreSQL server."
  type        = bool
  default     = true
}

variable "server_zone" {
  description = "Availability zone for the PostgreSQL server. Set null to let Azure decide."
  type        = string
  default     = null
}

variable "database_charset" {
  description = "Character set for the PostgreSQL database."
  type        = string
  default     = "UTF8"
}

variable "database_collation" {
  description = "Collation for the PostgreSQL database."
  type        = string
  default     = "en_US.utf8"
}

variable "tags" {
  description = "Tags applied to PostgreSQL resources."
  type        = map(string)
  default     = {}
}
