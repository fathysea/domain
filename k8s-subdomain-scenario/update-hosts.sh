#!/bin/bash

# Script to update /etc/hosts file with the required entries
# Run this script with sudo

HAPROXY_IP="192.168.150.141"  # Worker1 node IP for direct access to NGINX Ingress

echo "Updating /etc/hosts file..."
echo "This script requires sudo privileges to modify /etc/hosts"

# Backup current /etc/hosts
sudo cp /etc/hosts /etc/hosts.backup.$(date +%Y%m%d_%H%M%S)

# Remove existing entries if they exist
sudo sed -i '/myk8s.local/d' /etc/hosts

# Add new entries
echo "" | sudo tee -a /etc/hosts
echo "# Kubernetes subdomain scenario entries" | sudo tee -a /etc/hosts
echo "${HAPROXY_IP} name.myk8s.local" | sudo tee -a /etc/hosts
echo "${HAPROXY_IP} age.myk8s.local" | sudo tee -a /etc/hosts
echo "${HAPROXY_IP} hello.myk8s.local" | sudo tee -a /etc/hosts

echo ""
echo "/etc/hosts updated successfully!"
echo ""
echo "Added entries:"
echo "${HAPROXY_IP} name.myk8s.local"
echo "${HAPROXY_IP} age.myk8s.local"
echo "${HAPROXY_IP} hello.myk8s.local"
echo ""
echo "You can now test the applications:"
echo "  curl http://name.myk8s.local"
echo "  curl http://age.myk8s.local"
echo "  curl http://hello.myk8s.local"