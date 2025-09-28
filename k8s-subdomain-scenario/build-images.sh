#!/bin/bash

# Script to build and push Docker images to Docker Hub
# Make sure you're logged in to Docker Hub: docker login

# Set your Docker Hub username
DOCKERHUB_USERNAME="khaledhawil"

echo "Building and pushing applications to Docker Hub..."
echo "Make sure to replace 'your-dockerhub-username' with your actual Docker Hub username"
echo ""

# Build and push name-app
echo "Building name-app..."
cd apps/name-app
docker build -t ${DOCKERHUB_USERNAME}/name-app:latest .
docker push ${DOCKERHUB_USERNAME}/name-app:latest
cd ../..

# Build and push age-app
echo "Building age-app..."
cd apps/age-app
docker build -t ${DOCKERHUB_USERNAME}/age-app:latest .
docker push ${DOCKERHUB_USERNAME}/age-app:latest
cd ../..

# Build and push hello-app
echo "Building hello-app..."
cd apps/hello-app
docker build -t ${DOCKERHUB_USERNAME}/hello-app:latest .
docker push ${DOCKERHUB_USERNAME}/hello-app:latest
cd ../..

# Build HAProxy image
echo "Building HAProxy image..."
cd haproxy
docker build -t ${DOCKERHUB_USERNAME}/k8s-haproxy:latest .
docker push ${DOCKERHUB_USERNAME}/k8s-haproxy:latest
cd ..

echo "All images built and pushed successfully!"
echo ""
echo "Don't forget to update the Kubernetes manifests with your Docker Hub username!"