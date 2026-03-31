variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "location" {
  description = "Azure region for app resources."
  type        = string
}

variable "service_plan_name" {
  description = "Name of the Azure App Service plan."
  type        = string
}

variable "service_plan_sku_name" {
  description = "SKU for the Azure App Service plan."
  type        = string
}

variable "linux_web_app_name" {
  description = "Name of the Azure Linux Web App."
  type        = string
}

variable "linux_web_app_always_on" {
  description = "Whether Always On is enabled for the Linux Web App."
  type        = bool
}

variable "docker_image_name" {
  description = "Docker image name (e.g., 'api-server:onnx')."
  type        = string
  default     = ""
}

variable "docker_registry_url" {
  description = "Docker registry URL (e.g., 'alsact.azurecr.io')."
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

variable "tags" {
  description = "Tags applied to app resources."
  type        = map(string)
  default     = {}
}
