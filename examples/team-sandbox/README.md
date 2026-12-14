# Namespaced resource management lab

Two Kubernetes policy resources: a **ResourceQuota** limiting aggregate namespace usage and a **LimitRange** setting default requests/limits for containers. The separate Namespace manifest is included so the example is self-contained.

These manifests do **not** modify the existing nginx, axionui, or AGIC resources.

## Validate safely
```bash
kubectl config current-context
kubectl apply --dry-run=client -f examples/team-sandbox/namespace.yaml
kubectl apply --dry-run=client -f examples/team-sandbox/resourcequota.yaml
kubectl apply --dry-run=client -f examples/team-sandbox/limitrange.yaml
```

Client dry-run of namespaced objects may still require a namespace to exist for validation. Run server dry-run against a sandbox cluster if necessary. After reviewing the context and permissions, apply the namespace **first**, followed by quota and limit range:

```bash
kubectl apply -f examples/team-sandbox/namespace.yaml
kubectl apply -f examples/team-sandbox/resourcequota.yaml
kubectl apply -f examples/team-sandbox/limitrange.yaml
kubectl describe quota -n team-sandbox
kubectl describe limitrange -n team-sandbox
```

Do not apply these to a shared namespace without reviewing existing workloads. The manifests do not create workloads or cloud infrastructure.
