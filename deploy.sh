#!/bin/bash

echo "Building Docker image..."
docker build -t go-hello:latest .

echo "Deploying to Kubernetes..."
kubectl apply -f k8s/mysql-deployment.yaml
kubectl apply -f k8s/api-deployment.yaml

echo "Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/mysql
kubectl wait --for=condition=available --timeout=300s deployment/go-api

echo "Getting service info..."
kubectl get services

echo "Deployment complete!"
echo "API should be available at: http://localhost (if using minikube, run 'minikube service go-api')"