resource "azurerm_service_plan" "this" {
  name                = var.service_plan_name
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = var.service_plan_sku_name
  tags                = var.tags
}

resource "azurerm_linux_web_app" "this" {
  name                = var.linux_web_app_name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.this.id
  https_only          = true
  tags                = var.tags
  app_settings        = var.app_settings

  site_config {
    always_on                         = var.linux_web_app_always_on
    health_check_path                 = var.health_check_path != "" ? var.health_check_path : null
    health_check_eviction_time_in_min = var.health_check_eviction_time_in_min

    application_stack {
      docker_image_name        = var.docker_image_name != "" ? var.docker_image_name : null
      docker_registry_url      = var.docker_registry_url != "" ? var.docker_registry_url : null
      docker_registry_username = var.docker_registry_username != "" ? var.docker_registry_username : null
      docker_registry_password = var.docker_registry_password != "" ? var.docker_registry_password : null
    }
  }
}
