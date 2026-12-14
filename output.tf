output "cluster_name" {
  description = "Provisioned AKS cluster name."
  value       = azurerm_kubernetes_cluster.aks.name
}

output "resource_group" {
  description = "Resource group containing the AKS cluster."
  value       = azurerm_resource_group.rg.name
}

output "kube_config" {
  description = "Sensitive cluster kubeconfig; avoid printing or storing it in logs."
  value       = azurerm_kubernetes_cluster.aks.kube_config_raw
  sensitive   = true
}
