#!/bin/bash

# Script to deploy applications to Kubernetes

echo "Deploying applications to Kubernetes..."

# Apply all Kubernetes manifests
kubectl apply -f k8s-manifests/name-app.yaml
kubectl apply -f k8s-manifests/age-app.yaml
kubectl apply -f k8s-manifests/hello-app.yaml
kubectl apply -f k8s-manifests/ingress.yaml

echo "Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/name-app-deployment
kubectl wait --for=condition=available --timeout=300s deployment/age-app-deployment
kubectl wait --for=condition=available --timeout=300s deployment/hello-app-deployment

echo "Checking pod status..."
kubectl get pods -l "app in (name-app,age-app,hello-app)"

echo ""
echo "Checking services..."
kubectl get svc

echo ""
echo "Checking ingress..."
kubectl get ingress

echo ""
echo "Deployment completed!"
echo ""
echo "Next steps:"
echo "1. Start HAProxy (see start-haproxy.sh)"
echo "2. Update /etc/hosts file"
echo "3. Test the applications"