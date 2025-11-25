<!-- BEGIN_TF_DOCS -->
## Introduction
This repository contains a minimal Terraform deployment for the internal jta-web application.
It demonstrates a secure, private-by-default Azure architecture using:

- **AKS (Private Cluster)**  
- **PostgreSQL Flexible Server (private)**  
- **Azure Bastion (secure administration)**  
- **Private Storage Account**


This is a deployment slice intended for demonstration and interview purposes.

## **Architecture Overview**

- **Resource Group:** Container for all Azure resources.  
- **Virtual Network & Subnets:** App, DB, and Bastion subnets (private network).  
- **AKS Cluster:** Private API server, system-assigned identity, node pool in app subnet.  
- **PostgreSQL Flexible Server:** Delegated subnet, private-only access.  
- **Azure Bastion:** Secure SSH/RDP access without exposing VMs to the internet.  
- **Storage Account:** Private access only, restricted to VNet subnets.  





## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.4.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 3.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >= 3.0 |
| <a name="provider_random"></a> [random](#provider\_random) | >= 3.0 |


## Resources

| Name | Type |
|------|------|
| [azurerm_bastion_host.bastion](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/bastion_host) | resource |
| [azurerm_kubernetes_cluster.aks](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/kubernetes_cluster) | resource |
| [azurerm_postgresql_flexible_server.db](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/postgresql_flexible_server) | resource |
| [azurerm_public_ip.bastion_pip](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip) | resource |
| [azurerm_resource_group.rg](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group) | resource |
| [azurerm_storage_account.storage](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_account) | resource |
| [random_password.db_password](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_location"></a> [location](#input\_location) | n/a | `string` | `"West Europe"` | no |
| <a name="input_prefix"></a> [prefix](#input\_prefix) | n/a | `string` | `"jtaweb"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_aks_name"></a> [aks\_name](#output\_aks\_name) | n/a |
| <a name="output_db_name"></a> [db\_name](#output\_db\_name) | n/a |
| <a name="output_db_password"></a> [db\_password](#output\_db\_password) | n/a |
| <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name) | n/a |
| <a name="output_vnet_id"></a> [vnet\_id](#output\_vnet\_id) | n/a |

## **How to Use**


- **Authenticate to Azure:**  
  `az login`

- **Initialize Terraform:**  
  `terraform init`

- **Review the Deployment Plan:**  
  `terraform plan -out plan.bin`

- **Apply the Configuration:**  
  ⚠️ Only in a safe/test subscription  
  `terraform apply plan.bin`

- **Destroy the Infrastructure (Optional):**  
  If you want to clean up all resources created by this configuration:  
  `terraform destroy`
<!-- END_TF_DOCS -->