locals {
  common_tags = {
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Project     = "Azure-Hub-Spoke-Landing-Zone"
  }
}

resource "azurerm_resource_group" "landing_zone" {
  name     = "rg-azure-hub-spoke-landing-zone"
  location = var.location
  tags     = local.common_tags
}

module "network" {
  source              = "./modules/network"
  resource_group_name = azurerm_resource_group.landing_zone.name
  location            = azurerm_resource_group.landing_zone.location
  hub_vnet_cidr       = var.hub_vnet_cidr
  spoke_vnet_cidr     = var.spoke_vnet_cidr
  tags                = local.common_tags
}

module "private_storage" {
  source              = "./modules/private_storage"
  resource_group_name = azurerm_resource_group.landing_zone.name
  location            = azurerm_resource_group.landing_zone.location
  hub_vnet_id         = module.network.hub_vnet_id
  spoke_vnet_id       = module.network.spoke_vnet_id
  pe_subnet_id        = module.network.pe_subnet_id
  tags                = local.common_tags
}

module "governance" {
  source              = "./modules/governance"
  resource_group_id   = azurerm_resource_group.landing_zone.id
  resource_group_name = azurerm_resource_group.landing_zone.name
  location            = azurerm_resource_group.landing_zone.location
  tags                = local.common_tags
  depends_on          = [module.network, module.private_storage]
}
