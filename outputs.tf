output "resource_group_name" { value = azurerm_resource_group.landing_zone.name }
output "storage_account_name" { value = module.private_storage.storage_account_name }
output "private_endpoint_ip" { value = module.private_storage.private_endpoint_ip }
