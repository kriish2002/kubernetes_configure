# Ingress diagnostics

The current manifest uses `webapprouting.kubernetes.azure.com`. Verify that this ingress class exists; the cluster Terraform does not explicitly enable the application routing add-on.

```sh
kubectl get ingressclass
kubectl describe ingress apps-ingress -n default
kubectl get svc axionui-svc nginx-svc -n default
kubectl get endpointslices -n default
kubectl get pods -n default
```

For a 404, check the host and path rules. For a 502 or 503, check ready endpoints, service selectors and backend ports. For missing addresses, check the controller and events. Use the actual ingress address when checking DNS. These commands are read-only; do not apply Terraform to diagnose a live cluster.
