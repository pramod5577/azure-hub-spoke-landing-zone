variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "hub_vnet_id" { type = string }
variable "spoke_vnet_id" { type = string }
variable "pe_subnet_id" { type = string }
variable "tags" { type = map(string) }

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

resource "azurerm_storage_account" "secure_storage" {
  name                            = "stlandingzone${random_string.suffix.result}"
  resource_group_name             = var.resource_group_name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  public_network_access_enabled   = false
  allow_nested_items_to_be_public = false
  min_tls_version                 = "TLS1_2"
  tags                            = var.tags
}

resource "azurerm_private_dns_zone" "blob_dns" {
  name                = "privatelink.blob.core.windows.net"
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "hub_dns_link" {
  name                  = "link-hub-blob-dns"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.blob_dns.name
  virtual_network_id    = var.hub_vnet_id
}

resource "azurerm_private_dns_zone_virtual_network_link" "spoke_dns_link" {
  name                  = "link-spoke-blob-dns"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.blob_dns.name
  virtual_network_id    = var.spoke_vnet_id
}

resource "azurerm_private_endpoint" "blob_pe" {
  name                = "pe-storage-blob-01"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.pe_subnet_id
  tags                = var.tags

  private_service_connection {
    name                           = "psc-storage-blob"
    private_connection_resource_id = azurerm_storage_account.secure_storage.id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "pdz-group-blob"
    private_dns_zone_ids = [azurerm_private_dns_zone.blob_dns.id]
  }
}

output "storage_account_name" { value = azurerm_storage_account.secure_storage.name }
output "private_endpoint_ip" { value = azurerm_private_endpoint.blob_pe.private_service_connection[0].private_ip_address }
