# Kubernetes Subdomain Scenario with HAProxy

This project demonstrates a complete Kubernetes setup with:
- 3 containerized Python Flask applications (name, age, hello)
- Subdomain-based routing using NGINX Ingress Controller
- HAProxy as a load balancer/entry point
- Docker Hub registry for container images

## Architecture Flow

```
Client → HAProxy (port 80/443) → NGINX Ingress Controller (NodePort 31705/30854) → Kubernetes Service → Pod
```

## Prerequisites

- 3-node Kubernetes cluster with kubeadm
- NGINX Ingress Controller installed
- Docker installed and logged in to Docker Hub
- kubectl configured
- curl and jq for testing

## Your Current Setup

Based on your cluster information:
- Master node: 192.168.150.140
- Worker1 node: 192.168.150.141  
- Worker2 node: 192.168.150.142
- NGINX Ingress NodePort: 80:31705, 443:30854

## Step-by-Step Instructions

### Step 1: Prepare Docker Hub Images

1. **Login to Docker Hub:**
   ```bash
   docker login
   ```

2. **Update Docker Hub username in all files:**
   Replace `your-dockerhub-username` with your actual Docker Hub username in:
   - `k8s-manifests/name-app.yaml`
   - `k8s-manifests/age-app.yaml`
   - `k8s-manifests/hello-app.yaml`
   - `build-images.sh`
   - `start-haproxy.sh`

3. **Build and push images:**
   ```bash
   chmod +x build-images.sh
   ./build-images.sh
   ```

### Step 2: Deploy Applications to Kubernetes

1. **Deploy all applications:**
   ```bash
   chmod +x deploy-k8s.sh
   ./deploy-k8s.sh
   ```

2. **Verify deployments:**
   ```bash
   kubectl get pods,svc,ingress
   ```

### Step 3: Start HAProxy

1. **Start HAProxy container:**
   ```bash
   chmod +x start-haproxy.sh
   ./start-haproxy.sh
   ```

2. **Verify HAProxy is running:**
   ```bash
   docker logs k8s-haproxy
   docker ps | grep haproxy
   ```

### Step 4: Update /etc/hosts

1. **Update hosts file:**
   ```bash
   chmod +x update-hosts.sh
   sudo ./update-hosts.sh
   ```

   This will add:
   ```
   127.0.0.1 name.myk8s.local
   127.0.0.1 age.myk8s.local
   127.0.0.1 hello.myk8s.local
   ```

### Step 5: Test the Complete Setup

1. **Run tests:**
   ```bash
   chmod +x test-apps.sh
   ./test-apps.sh
   ```

2. **Manual testing:**
   ```bash
   # Through HAProxy
   curl http://name.myk8s.local
   curl http://age.myk8s.local  
   curl http://hello.myk8s.local

   # Direct to NodePort (bypassing HAProxy)
   curl -H "Host: name.myk8s.local" http://192.168.150.141:31705
   ```

3. **Browser testing:**
   Open in your browser:
   - http://name.myk8s.local
   - http://age.myk8s.local
   - http://hello.myk8s.local
   - http://localhost:8080/stats (HAProxy stats)

## Application Details

### Name App
- **URL:** http://name.myk8s.local
- **Response:** JSON with name "John Doe"
- **Health check:** http://name.myk8s.local/health

### Age App  
- **URL:** http://age.myk8s.local
- **Response:** JSON with age "25"
- **Health check:** http://age.myk8s.local/health

### Hello App
- **URL:** http://hello.myk8s.local  
- **Response:** JSON with "Hello World!" message
- **Health check:** http://hello.myk8s.local/health

## Traffic Flow Verification

1. **HAProxy Stats:** http://localhost:8080/stats
2. **Check NGINX Ingress logs:**
   ```bash
   kubectl logs -n ingress-nginx -l app.kubernetes.io/name=ingress-nginx
   ```
3. **Check application pods:**
   ```bash
   kubectl logs -l app=name-app
   kubectl logs -l app=age-app  
   kubectl logs -l app=hello-app
   ```

## Troubleshooting

### Common Issues

1. **DNS not resolving:**
   - Verify /etc/hosts entries
   - Try `ping name.myk8s.local`

2. **HAProxy not accessible:**
   - Check container: `docker logs k8s-haproxy`
   - Verify ports: `netstat -tlnp | grep :80`

3. **Kubernetes services not responding:**
   - Check pods: `kubectl get pods`
   - Check services: `kubectl get svc`
   - Check ingress: `kubectl describe ingress apps-ingress`

4. **Images not pulling:**
   - Verify Docker Hub images are public or cluster has pull secrets
   - Check image names in manifests

### Debugging Commands

```bash
# Check all resources
kubectl get all

# Check ingress details  
kubectl describe ingress apps-ingress

# Check NGINX Ingress Controller
kubectl get pods -n ingress-nginx

# Test direct NodePort access
curl -H "Host: name.myk8s.local" http://192.168.150.141:31705

# Check HAProxy container
docker exec -it k8s-haproxy cat /usr/local/etc/haproxy/haproxy.cfg
```

## Cleanup

To remove everything:

```bash
# Stop HAProxy
docker stop k8s-haproxy
docker rm k8s-haproxy

# Remove Kubernetes resources  
kubectl delete -f k8s-manifests/

# Remove Docker images (optional)
docker rmi your-dockerhub-username/name-app:latest
docker rmi your-dockerhub-username/age-app:latest  
docker rmi your-dockerhub-username/hello-app:latest
docker rmi your-dockerhub-username/k8s-haproxy:latest

# Restore /etc/hosts
sudo cp /etc/hosts.backup.* /etc/hosts
```

## Architecture Benefits

- **High Availability:** HAProxy distributes traffic across multiple worker nodes
- **Scalability:** Each app can be scaled independently
- **Flexibility:** Easy to add new subdomains/applications
- **Monitoring:** HAProxy provides detailed stats and health checks
- **Security:** Single entry point, internal cluster communication