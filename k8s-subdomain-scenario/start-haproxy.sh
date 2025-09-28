#!/bin/bash

# Script to start HAProxy container
# This assumes you have the HAProxy image built and available

DOCKERHUB_USERNAME="khaledhawil"

echo "Starting HAProxy container..."

# Stop existing HAProxy container if running
sudo docker stop k8s-haproxy 2>/dev/null || true
sudo docker rm k8s-haproxy 2>/dev/null || true

# Start HAProxy container with sudo for port binding
# We'll use host network mode so HAProxy can bind to host ports 80 and 443
sudo docker run -d \
  --name k8s-haproxy \
  --restart unless-stopped \
  --network host \
  ${DOCKERHUB_USERNAME}/k8s-haproxy:latestt to start HAProxy container
# This assumes you have the HAProxy image built and available

DOCKERHUB_USERNAME="khaledhawil"

echo "Starting HAProxy container..."

# Stop existing HAProxy container if running
docker stop k8s-haproxy 2>/dev/null || true
docker rm k8s-haproxy 2>/dev/null || true

# Start HAProxy container
# We'll use host network mode so HAProxy can bind to host ports 80 and 443
docker run -d \
  --name k8s-haproxy \
  --restart unless-stopped \
  --network host \
  ${DOCKERHUB_USERNAME}/k8s-haproxy:latest

echo "HAProxy container started!"

echo ""
echo "HAProxy is now running on:"
echo "  - HTTP: http://localhost:8080"
echo "  - HTTPS: https://localhost:8443"
echo "  - Stats: http://localhost:9090/stats"
echo ""
echo "Check container status:"
echo "  docker logs k8s-haproxy"
echo "  docker ps | grep haproxy"