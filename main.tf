resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-rg"
  location = var.location
}



resource "random_password" "db_password" {
length = 16
special = true
}


resource "azurerm_postgresql_flexible_server" "db" {
name = "${var.prefix}-pg"
resource_group_name = azurerm_resource_group.rg.name
location = var.location
administrator_login = "adminuser"
administrator_password = random_password.db_password.result
version = "13"


delegated_subnet_id = azurerm_subnet.db.id
sku_name = "Standard_B1ms"



}


resource "azurerm_kubernetes_cluster" "aks" {
name = "${var.prefix}-aks"
location = var.location
resource_group_name = azurerm_resource_group.rg.name
dns_prefix = var.prefix


default_node_pool {
name = "default"
node_count = 1
vm_size = "Standard_B2s"
vnet_subnet_id = azurerm_subnet.app.id
}


identity {
type = "SystemAssigned"
}


private_cluster_enabled = true


network_profile {
network_plugin = "azure"
}
}


resource "azurerm_public_ip" "bastion_pip" {
name = "${var.prefix}-bastion-pip"
resource_group_name = azurerm_resource_group.rg.name
location = var.location
allocation_method = "Static"
sku = "Standard"
}


resource "azurerm_bastion_host" "bastion" {
name = "${var.prefix}-bastion"
resource_group_name = azurerm_resource_group.rg.name
location = var.location


ip_configuration {
name = "config"
subnet_id = azurerm_subnet.app.id
public_ip_address_id = azurerm_public_ip.bastion_pip.id
}
}

resource "azurerm_storage_account" "storage" {
  name                     = lower(replace("${var.prefix}storage", "-", ""))
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  network_rules {
    default_action             = "Deny"
    virtual_network_subnet_ids = [azurerm_subnet.app.id]
  }
}