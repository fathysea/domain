#!/bin/bash

echo "Testing Load Balancing Without HAProxy"
echo "====================================="

echo ""
echo "1. Pod Distribution:"
kubectl get pods -o wide -l "app in (name-app,age-app,hello-app)"

echo ""
echo "2. Service Endpoints:"
echo "===================="
kubectl get endpoints name-app-service age-app-service hello-app-service

echo ""
echo "3. Testing Worker1 NodePort (192.168.150.141:31705) - Multiple Requests:"
echo "======================================================================="
echo ""
echo "Name service (10 requests):"
for i in {1..10}; do
    echo -n "Request $i: "
    curl -s -H "Host: name.myk8s.local" http://192.168.150.141:31705 | jq -r '.pod'
done

echo ""
echo "4. Testing Worker2 NodePort (192.168.150.142:31705) - Multiple Requests:"
echo "======================================================================="
echo ""
echo "Name service (10 requests):"
for i in {1..10}; do
    echo -n "Request $i: "
    curl -s -H "Host: name.myk8s.local" http://192.168.150.142:31705 | jq -r '.pod'
done

echo ""
echo "5. Analysis:"
echo "==========="
echo "- If you see the same pod name in all responses, it means Kubernetes service"
echo "  is using session affinity or the service is routing to the same pod"
echo "- If you see different pod names, load balancing is working"
echo ""
echo "Expected behavior: You should see both pods responding:"
echo "  - name-app-deployment-5dcdf4fdbb-hv2zq (on worker1)"  
echo "  - name-app-deployment-5dcdf4fdbb-s6h4z (on worker2)"