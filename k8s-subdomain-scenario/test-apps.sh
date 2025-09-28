#!/bin/bash

# Script to test all applications

echo "Testing all applications..."
echo "=========================="

echo ""
echo "Testing name service:"
curl -s http://name.myk8s.local | jq .

echo ""
echo "Testing age service:"
curl -s http://age.myk8s.local | jq .

echo ""
echo "Testing hello service:"
curl -s http://hello.myk8s.local | jq .

echo ""
echo "Testing through direct NodePort (without HAProxy):"
echo "Name app: http://192.168.150.141:31705 with Host header"
curl -s -H "Host: name.myk8s.local" http://192.168.150.141:31705 | jq .

echo ""
echo "Age app: http://192.168.150.141:31705 with Host header"
curl -s -H "Host: age.myk8s.local" http://192.168.150.141:31705 | jq .

echo ""
echo "Hello app: http://192.168.150.141:31705 with Host header"
curl -s -H "Host: hello.myk8s.local" http://192.168.150.141:31705 | jq .