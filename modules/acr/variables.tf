variable "registry_name" {
  description = "Name of the Azure Container Registry."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "location" {
  description = "Azure region for the container registry."
  type        = string
}

variable "registry_sku" {
  description = "SKU name for the container registry."
  type        = string
  default     = "Basic"
}

variable "admin_enabled" {
  description = "Whether admin user is enabled for the container registry."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to the container registry."
  type        = map(string)
  default     = {}
}
