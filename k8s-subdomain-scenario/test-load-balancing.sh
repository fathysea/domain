#!/bin/bash

# Enhanced script to test load balancing across nodes

echo "Testing Load Balancing Behavior"
echo "================================"

echo ""
echo "1. Pod Distribution:"
echo "===================="
kubectl get pods -o wide -l "app in (name-app,age-app,hello-app)"

echo ""
echo "2. Testing HAProxy Load Balancing (multiple requests):"
echo "======================================================"

echo ""
echo "Name service (10 requests through HAProxy):"
for i in {1..10}; do
    echo -n "Request $i: "
    curl -s http://name.myk8s.local | jq -r '.pod'
done

echo ""
echo "Age service (10 requests through HAProxy):"
for i in {1..10}; do
    echo -n "Request $i: "
    curl -s http://age.myk8s.local | jq -r '.pod'
done

echo ""
echo "Hello service (10 requests through HAProxy):"
for i in {1..10}; do
    echo -n "Request $i: "
    curl -s http://hello.myk8s.local | jq -r '.pod'
done

echo ""
echo "3. Testing Both Worker Nodes Directly:"
echo "======================================"

echo ""
echo "Direct to Worker1 (192.168.150.141:31705):"
echo "Name app:"
for i in {1..5}; do
    echo -n "Request $i: "
    curl -s -H "Host: name.myk8s.local" http://192.168.150.141:31705 | jq -r '.pod'
done

echo ""
echo "Direct to Worker2 (192.168.150.142:31705):"
echo "Name app:"
for i in {1..5}; do
    echo -n "Request $i: "
    curl -s -H "Host: name.myk8s.local" http://192.168.150.142:31705 | jq -r '.pod'
done

echo ""
echo "4. HAProxy Stats:"
echo "================"
echo "Check HAProxy stats at: http://localhost:8080/stats"
curl -s http://localhost:8080/stats | grep -E "(worker1|worker2)" | head -2

echo ""
echo "5. Service Endpoints:"
echo "===================="
kubectl get endpoints name-app-service age-app-service hello-app-service