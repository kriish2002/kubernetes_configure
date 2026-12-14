# AKS and Kubernetes deployment runbook

## Pre-flight checklist

1. Verify the active Azure subscription and Kubernetes context.
2. Confirm the `default` namespace exists and is the intended target.
3. Check `kubectl get ingressclass`; the manifests require `webapprouting.kubernetes.azure.com`.
4. Review the sample container image sources and existing workloads.
5. List existing Ingress objects before selecting combined or separate routes.

## Apply and verify application resources

```bash
kubectl config current-context
kubectl apply --dry-run=client -f axionui/deployment.yaml -f axionui/service.yaml
kubectl apply --dry-run=client -f nginx/deployment.yaml -f nginx/service.yaml
kubectl apply -f axionui/deployment.yaml -f axionui/service.yaml
kubectl apply -f nginx/deployment.yaml -f nginx/service.yaml
kubectl rollout status deployment/axionui-deployment --timeout=180s
kubectl rollout status deployment/nginx-deployment --timeout=180s
kubectl get svc axionui-svc nginx-svc
kubectl get endpointslices -l kubernetes.io/service-name=axionui-svc
kubectl get endpointslices -l kubernetes.io/service-name=nginx-svc
```

Apply **either** `ingress.yml` or the two app-specific Ingress manifests after verifying the controller. Both patterns have overlapping hosts and paths.

## Diagnose failures

- **Pending:** `kubectl describe pod POD_NAME`; inspect scheduling, quotas and image pull events.
- **CrashLoopBackOff:** `kubectl logs POD_NAME --previous`; check application logs.
- **No ready endpoints:** inspect pod readiness, service selectors, and target ports.
- **404:** check ingress class, host headers and path rules.
- **502/503:** check endpoints, backends, and ingress controller logs.
- **DNS mismatch:** verify public records point to the actual ingress address.

## Rollback

For deployments, inspect rollout history before `kubectl rollout undo deployment/DEPLOYMENT_NAME`. Restore a reviewed previous Ingress manifest for routing regressions. Do not use `terraform destroy` for application rollback.
