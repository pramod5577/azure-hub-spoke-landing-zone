variable "resource_group_id" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "tags" { type = map(string) }

data "azurerm_policy_definition" "require_tag" {
  display_name = "Require a tag on resources"
}

resource "azurerm_resource_group_policy_assignment" "enforce_env_tag" {
  name                 = "enforce-environment-tag"
  resource_group_id    = var.resource_group_id
  policy_definition_id = data.azurerm_policy_definition.require_tag.id
  description          = "Enforces mandatory Environment tag on all resources in the Landing Zone RG"
  display_name         = "Require Environment Tag"

  parameters = jsonencode({
    tagName = {
      value = "Environment"
    }
  })
}

resource "azurerm_recovery_services_vault" "rsv" {
  name                = "rsv-landingzone-centralindia-01"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
  soft_delete_enabled = false
  tags                = var.tags
}

resource "azurerm_backup_policy_vm" "daily_policy" {
  name                = "policy-daily-vm-backup"
  resource_group_name = var.resource_group_name
  recovery_vault_name = azurerm_recovery_services_vault.rsv.name

  backup {
    frequency = "Daily"
    time      = "23:00"
  }

  retention_daily {
    count = 7
  }
}
