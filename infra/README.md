# demo1 — Dev (kind)

Local Kubernetes workspace for verifying Launchpad before switching to a cloud provider.

## Prerequisites

Launchpad starts the kind cluster for you when you provision a Dev (kind) workspace
(``scripts/kind-up.sh``). Destroying the last Dev workspace tears it down
(``scripts/kind-down.sh``).

You still need Docker, kind, and kubectl installed, plus:

```
KUBERNETES_ENABLED=true
KUBERNETES_IN_CLUSTER=false
KUBERNETES_CONTEXT=kind-launchpad
```

in `apps/api/.env`, then restart the API and Celery worker once.

## Apply from the sandbox terminal

```bash
kubectl config use-context kind-launchpad
kubectl apply -f infra/k8s/manifests/
# or: helm upgrade --install app-chart infra/helm/app-chart/
```

When everything looks healthy, reopen **Provision**, pick GCP/AWS/Azure/Cloudflare,
and regenerate this workspace (or create a new one) with real cloud credentials.
