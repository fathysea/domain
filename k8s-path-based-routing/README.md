# Path-Based Routing Kubernetes Setup

This project demonstrates path-based routing in Kubernetes using a single domain with different paths routing to different services.

## Architecture

```
www.example.com/        → web-service   (port 80)
www.example.com/api     → api-service   (port 8080)  
www.example.com/admin   → admin-service (port 3000)
```

## Applications

### 1. Web App (/)
- **Port:** 80
- **Features:** HTML landing page with navigation
- **Endpoints:** `/`, `/json`, `/health`

### 2. API App (/api)
- **Port:** 8080  
- **Features:** RESTful API with users and products
- **Endpoints:** `/`, `/users`, `/products`, `/health`

### 3. Admin App (/admin)
- **Port:** 3000
- **Features:** Admin dashboard with system stats
- **Endpoints:** `/`, `/logs`, `/stats`, `/config`, `/health`

## Quick Deploy

1. **Build and push images:**
   ```bash
   chmod +x *.sh
   ./build-images.sh
   ```

2. **Deploy to Kubernetes:**
   ```bash
   ./deploy-k8s.sh
   ```

3. **Update hosts file:**
   ```bash
   sudo ./update-hosts.sh
   ```

4. **Test applications:**
   ```bash
   ./test-apps.sh
   ```

## Manual Testing

```bash
# Through NodePort (31705)
curl http://www.example.com:31705/
curl http://www.example.com:31705/api/users
curl http://www.example.com:31705/admin/stats

# With Host header
curl -H "Host: www.example.com" http://192.168.150.141:31705/api
```

## Browser Access

- **Web App:** http://www.example.com:31705/
- **API Service:** http://www.example.com:31705/api
- **Admin Panel:** http://www.example.com:31705/admin

## Ingress Configuration

The ingress uses NGINX rewrite rules to properly route requests:

- `/` → web-service
- `/api` → api-service 
- `/admin` → admin-service

Each path preserves the original request structure while routing to the appropriate backend service.