output "resource_group_name" {
value = azurerm_resource_group.rg.name
}


output "vnet_id" {
value = azurerm_virtual_network.vnet.id
}


output "db_name" {
value = azurerm_postgresql_flexible_server.db.name
}


output "db_password" {
value = random_password.db_password.result
sensitive = true
}


output "aks_name" {
value = azurerm_kubernetes_cluster.aks.name
}