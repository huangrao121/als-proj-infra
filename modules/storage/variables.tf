variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "location" {
  description = "Azure region for storage resources."
  type        = string
}

variable "storage_account_name" {
  description = "Globally unique name of the Azure Storage Account."
  type        = string
}

variable "storage_account_tier" {
  description = "Storage account performance tier."
  type        = string
}

variable "storage_account_replication_type" {
  description = "Storage account replication type."
  type        = string
}

variable "storage_container_name" {
  description = "Name of the Azure Storage container."
  type        = string
}

variable "tags" {
  description = "Tags applied to storage resources."
  type        = map(string)
  default     = {}
}
