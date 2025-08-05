#!/bin/bash
# Script to install Argo CD in a KIND cluster
set -e

# Create the argocd namespace
kubectl create namespace argocd || true

# Install Argo CD components
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# Wait for Argo CD server to be ready
kubectl wait --for=condition=available --timeout=180s deployment/argocd-server -n argocd

# Forward the Argo CD API server to localhost:8080
# Uncomment the next line if you want to access the UI locally
# kubectl port-forward svc/argocd-server -n argocd 8080:443

# Get the initial admin password
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d; echo

echo "Argo CD installed. Access the UI by port-forwarding and login with username 'admin' and the password above."
