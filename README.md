# Platform Engineering IDP

A portfolio-grade Internal Developer Platform (IDP) for creating and deploying independently deployable services through a self-service workflow.

## Architecture

Developer -> Backstage -> GitHub -> GitHub Actions -> Container Registry -> Argo CD -> Kubernetes

Supporting capabilities:
- Terraform for infrastructure as code
- Helm for application packaging
- Prometheus + Grafana for metrics
- Loki for logs
- Kyverno for Kubernetes policy guardrails
- Trivy for container security scanning

## Repository layout

```text
platform-engineering-idp/
├── backstage/
│   └── catalog-info.yaml
├── service-template/
│   ├── template.yaml
│   └── skeleton/
│       ├── catalog-info.yaml
│       ├── Dockerfile
│       ├── helm/
│       ├── src/
│       └── .github/workflows/ci.yml
├── infrastructure/
│   └── terraform/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── gitops/
│   ├── argocd/
│   │   ├── project.yaml
│   │   └── application.yaml
│   └── environments/
│       └── demo-service/
│           ├── values-dev.yaml
│           └── values-prod.yaml
├── policies/
│   └── kyverno/
│       └── require-resource-limits.yaml
├── observability/
│   ├── prometheus-values.yaml
│   └── grafana-dashboard.json
├── scripts/
│   ├── bootstrap.sh
│   └── destroy.sh
└── docs/
    ├── architecture.md
    ├── local-setup.md
    └── resume-bullets.md
```

## Quick start

This repository is intentionally designed to be understandable and extensible. For a real cloud deployment, configure AWS credentials and a remote Terraform state backend before applying infrastructure.

### Local Kubernetes

Requirements:
- Docker
- kubectl
- Helm
- Terraform
- kind or another Kubernetes cluster
- GitHub account
- Argo CD CLI (optional)

Create a cluster:

```bash
kind create cluster --name platform-idp
```

Install Argo CD:

```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

Apply the demo service:

```bash
kubectl create namespace demo
helm upgrade --install demo-service service-template/skeleton/helm/demo-service \
  --namespace demo \
  --create-namespace
```

## Portfolio story

The key idea is not "I deployed Kubernetes."

The platform gives developers a paved road:

1. Select **Create Service** in Backstage.
2. Choose a service name and owner.
3. A standardized repository is generated.
4. CI tests, builds, scans, and publishes the image.
5. GitOps deploys the service to Kubernetes.
6. Observability and security policies are applied automatically.

## Production hardening ideas

Before calling this production-ready, add:
- Terraform remote state with locking
- AWS EKS instead of kind
- IAM Roles for Service Accounts / EKS Pod Identity
- External Secrets backed by AWS Secrets Manager
- private container registry
- TLS and external DNS
- Argo CD SSO/RBAC
- image signing and verification
- progressive delivery with Argo Rollouts
- automated dev -> staging -> production promotion
- SLOs and alert rules
- cost dashboards
