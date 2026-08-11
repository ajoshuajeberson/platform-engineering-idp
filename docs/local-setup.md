# Local setup

## 1. Create a cluster

```bash
kind create cluster --name platform-idp
```

## 2. Install Argo CD

```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

## 3. Install Kyverno

```bash
helm repo add kyverno https://kyverno.github.io/kyverno/
helm repo update
helm upgrade --install kyverno kyverno/kyverno -n kyverno --create-namespace
kubectl apply -f policies/kyverno/require-resource-limits.yaml
```

## 4. Install the demo service

```bash
kubectl create namespace demo
helm upgrade --install demo-service service-template/skeleton/helm/demo-service \
  --namespace demo
```

## 5. Verify

```bash
kubectl get pods -n demo
kubectl get svc -n demo
kubectl get applications -n argocd
```

## 6. Run the service locally

```bash
kubectl port-forward -n demo svc/demo-service 8080:80
curl http://localhost:8080/health
```
