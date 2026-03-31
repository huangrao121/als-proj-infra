locals {
  project_tags = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
  }
}

module "resource_group" {
  source = "../../modules/resource_group"

  name     = var.resource_group_name
  location = var.location
  tags     = local.project_tags
}


module "app" {
  source = "../../modules/app"

  resource_group_name              = module.resource_group.name
  location                         = module.resource_group.location
  service_plan_name                = var.service_plan_name
  service_plan_sku_name            = var.service_plan_sku_name
  linux_web_app_name               = var.linux_web_app_name
  linux_web_app_always_on          = var.linux_web_app_always_on
  docker_image_name                = var.docker_image_name
  docker_registry_url              = var.docker_registry_url
  docker_registry_username         = var.docker_registry_username
  docker_registry_password         = var.docker_registry_password
  app_settings                     = var.app_settings
  health_check_path                = var.health_check_path
  health_check_eviction_time_in_min = var.health_check_eviction_time_in_min
  tags                             = local.project_tags
}

module "sql" {
  source = "../../modules/sql"

  resource_group_name    = module.resource_group.name
  location               = module.resource_group.location
  server_name            = var.postgresql_server_name
  administrator_login    = var.postgresql_administrator_login
  administrator_password = var.postgresql_administrator_password
  database_name          = var.postgresql_database_name
  server_version         = var.postgresql_server_version
  server_sku_name        = var.postgresql_server_sku_name
  server_storage_mb      = var.postgresql_server_storage_mb
  backup_retention_days  = var.postgresql_backup_retention_days
  tags                   = local.project_tags
}


module "storage" {
  source = "../../modules/storage"

  resource_group_name             = module.resource_group.name
  location                        = module.resource_group.location
  storage_account_name            = var.storage_account_name
  storage_account_tier            = var.storage_account_tier
  storage_account_replication_type = var.storage_account_replication_type
  storage_container_name          = var.storage_container_name
  tags                            = local.project_tags
}

module "acr" {
  source = "../../modules/acr"

  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  registry_name       = var.registry_name
  registry_sku        = var.registry_sku
  tags                = local.project_tags
}

import {
  to = module.acr.azurerm_container_registry.this
  id = "/subscriptions/ac4fa2b8-49bc-470d-81d3-86208deabf36/resourceGroups/als-project-dev-rg/providers/Microsoft.ContainerRegistry/registries/alsact"
}
