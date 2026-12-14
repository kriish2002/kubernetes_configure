# Kubernetes Configuration — AKS, Nginx and AxionUI

Kubernetes manifests for two applications on Azure Kubernetes Service (AKS), with Terraform for the AKS resource group and cluster.

## Repository layout

| Path | Purpose |
| --- | --- |
| `main.tf`, `provider.tf`, `variables.tf`, `output.tf` | Basic AKS provisioning |
| `axionui/` | AxionUI Deployment, Service, and optional Ingress |
| `nginx/` | Nginx Deployment, Service, and optional Ingress |
| `ingress.yml` | Combined host-based Ingress |
| `examples/team-sandbox/` | ResourceQuota and LimitRange lab |
| `docs/` | Operations and troubleshooting runbooks |

## Before you start

Install Terraform >= 1.5, Azure CLI, and kubectl. Use a test subscription and verify your kubeconfig context before applying anything. The Ingress manifests use the class `webapprouting.kubernetes.azure.com`; the Terraform config does not install or enable the controller automatically.

## Terraform

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan -var="resource_group_name=rg-demo" -var="location=eastus" \
  -var="cluster_name=aks-demo" -var="dns_prefix=aks-demo" \
  -var="node_count=2" -var="vm_size=Standard_D2s_v3"
```

Review the plan and Azure subscription before applying. The `kube_config` output is sensitive; protect Terraform state.

## Kubernetes applications

```bash
kubectl config current-context
kubectl apply --dry-run=client -f axionui/deployment.yaml -f axionui/service.yaml
kubectl apply --dry-run=client -f nginx/deployment.yaml -f nginx/service.yaml
kubectl apply -f axionui/deployment.yaml -f axionui/service.yaml
kubectl apply -f nginx/deployment.yaml -f nginx/service.yaml
kubectl rollout status deployment/axionui-deployment
kubectl rollout status deployment/nginx-deployment
```

**Choose one Ingress approach:** apply either `ingress.yml` (combined) or `axionui/Ingress.yaml` and `nginx/Ingress.yaml` (separate). They use overlapping host/path routes and must not be applied together.

This repository uses the Azure application routing ingress class, not the AGIC ingress class. See [deployment runbook](docs/deployment-runbook.md) and [Ingress diagnostics](docs/ingress-diagnostics.md).
