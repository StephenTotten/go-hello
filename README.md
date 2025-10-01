# Go CRUD API with MySQL on Kubernetes

A simple Go REST API with MySQL database deployed on Kubernetes.

## Prerequisites

- Docker
- Kubernetes cluster (minikube, Docker Desktop, etc.)
- kubectl configured

## Quick Start

### 1. Deploy to Kubernetes
```bash
# Windows
deploy.bat

# Linux/Mac
chmod +x deploy.sh
./deploy.sh
```

### 2. Test the API

Get service URL:
```bash
# For minikube
minikube service go-api --url

# For Docker Desktop
kubectl get services
```

### 3. API Endpoints

**Create user:**
```bash
curl -X POST http://localhost/users \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com"}'
```

**Get all users:**
```bash
curl http://localhost/users
```

**Get user by ID:**
```bash
curl http://localhost/users/1
```

**Update user:**
```bash
curl -X PUT http://localhost/users/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"John Smith","email":"johnsmith@example.com"}'
```

**Delete user:**
```bash
curl -X DELETE http://localhost/users/1
```

## Architecture

- **Go API**: REST API with CRUD operations
- **MySQL**: Database for persistent storage
- **Kubernetes**: Container orchestration
- **Docker**: Containerization

## Files

- `main.go` - Go API application
- `Dockerfile` - Container image definition
- `k8s/mysql-deployment.yaml` - MySQL deployment and service
- `k8s/api-deployment.yaml` - Go API deployment and service
- `deploy.bat/deploy.sh` - Deployment scripts