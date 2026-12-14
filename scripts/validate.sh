#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if command -v terraform >/dev/null 2>&1; then
  echo "==> Terraform formatting"
  terraform fmt -check -recursive
  echo "==> Terraform initialization (backend disabled)"
  terraform init -backend=false -input=false
  echo "==> Terraform validation"
  terraform validate
else
  echo "SKIP: terraform is not installed" >&2
fi

if command -v kubectl >/dev/null 2>&1; then
  echo "==> Kubernetes manifests: client-side dry run only"
  for manifest in \
    axionui/deployment.yaml axionui/service.yaml axionui/Ingress.yaml \
    nginx/deployment.yaml nginx/service.yaml nginx/Ingress.yaml \
    ingress.yml \
    examples/team-sandbox/namespace.yaml \
    examples/team-sandbox/resourcequota.yaml \
    examples/team-sandbox/limitrange.yaml; do
    echo "Validating ${manifest}"
    kubectl apply --dry-run=client --validate=false -f "${manifest}" >/dev/null
  done
else
  echo "SKIP: kubectl is not installed" >&2
fi

echo "Validation commands completed; review any SKIP messages."
