resource "azurerm_resource_group" "aks" {
  name     = "openwebui-aks-rg"
  location = "Central India"
}

resource "azurerm_kubernetes_cluster" "main" {
  name                = "openwebui-aks"
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
  dns_prefix          = "openwebuiaks"
  kubernetes_version  = "1.31.11"

  default_node_pool {
    name            = "default"
    node_count      = 1
    vm_size         = "Standard_D2s_v3"
    os_disk_size_gb = 30
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }

  tags = {
    Environment = "DevOps-Project"
    Tool        = "Terraform-AKS"
  }
}

output "kube_config" {
  value     = azurerm_kubernetes_cluster.main.kube_config_raw
  sensitive = true
}

output "cluster_name" {
  value = azurerm_kubernetes_cluster.main.name
}

output "cluster_id" {
  value = azurerm_kubernetes_cluster.main.id
}

output "cluster_endpoint" {
  value = azurerm_kubernetes_cluster.main.fqdn
}
