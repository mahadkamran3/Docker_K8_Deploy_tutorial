# Docker & Kubernetes Tutorial

A comprehensive hands-on tutorial for learning Docker containerization and Kubernetes orchestration. This repository contains practical examples and exercises covering container creation, deployment, scaling, and management.

## 📋 Table of Contents

- [Overview](#overview)
- [Prerequisites](#prerequisites)
- [Repository Structure](#repository-structure)
- [Getting Started](#getting-started)
- [Tutorials](#tutorials)
  - [1. Containers and Docker](#1-containers-and-docker)
  - [2. Introduction to Kubernetes](#2-introduction-to-kubernetes)
  - [3. Kubernetes Scaling and Updates](#3-kubernetes-scaling-and-updates)
- [Commands Reference](#commands-reference)
- [Best Practices](#best-practices)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)

## 🎯 Overview

This tutorial series covers:
- Docker fundamentals and containerization
- Building and managing Docker images
- Kubernetes basics and pod management
- Deployments, services, and scaling
- ConfigMaps and environment variables
- Application updates and rollbacks

## 📋 Prerequisites

Before starting this tutorial, ensure you have:

- Basic knowledge of JavaScript/Node.js
- Docker installed on your machine
- Kubernetes cluster access (minikube, Docker Desktop, or cloud provider)
- kubectl CLI tool installed
- Git for version control

### Installation Links

- [Docker Desktop](https://docs.docker.com/get-docker/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Minikube](https://minikube.sigs.k8s.io/docs/start/) (for local Kubernetes)

## 📁 Repository Structure

```
├── src/
│   ├── ContainersAndDocker/          # Docker basics and containerization
│   │   ├── app.js                    # Simple Node.js application
│   │   ├── Dockerfile                # Docker image configuration
│   │   └── package.json              # Node.js dependencies
│   │
│   ├── IntroKubernetes/              # Kubernetes fundamentals
│   │   ├── app.js                    # Application for K8s deployment
│   │   ├── Dockerfile                # Docker image for K8s
│   │   ├── hello-world-apply.yaml    # Declarative K8s deployment
│   │   ├── hello-world-create.yaml   # Imperative K8s deployment
│   │   └── package.json              # Application dependencies
│   │
│   └── K8sScaleAndUpdate/            # Advanced Kubernetes concepts
│       ├── app.js                    # Scalable application
│       ├── deployment.yaml           # Kubernetes deployment config
│       ├── deployment-configmap-env-var.yaml  # ConfigMap example
│       ├── Dockerfile                # Optimized Docker image
│       └── package.json              # Dependencies
│
├── .gitignore                        # Git ignore patterns
├── LICENSE                           # License information
└── README.md                         # This file
```

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/Docker_Kubernetes_K8-Deployment.git
   cd Docker_Kubernetes_K8-Deployment
   ```

2. **Verify prerequisites:**
   ```bash
   docker --version
   kubectl version --client
   ```

3. **Start with the first tutorial:**
   ```bash
   cd src/ContainersAndDocker
   ```

## 📚 Tutorials

### 1. Containers and Docker

**Location:** `src/ContainersAndDocker/`

Learn the basics of containerization with Docker:

1. **Build the Docker image:**
   ```bash
   docker build -t hello-world-docker .
   ```

2. **Run the container:**
   ```bash
   docker run -p 8080:8080 hello-world-docker
   ```

3. **Test the application:**
   ```bash
   curl http://localhost:8080
   ```

**Key Concepts:**
- Dockerfile structure and commands
- Image layers and optimization
- Port mapping and networking
- Container lifecycle management

### 2. Introduction to Kubernetes

**Location:** `src/IntroKubernetes/`

Deploy your first application to Kubernetes:

1. **Build and tag the image:**
   ```bash
   docker build -t hello-world-k8s:v1 .
   ```

2. **Deploy using kubectl create:**
   ```bash
   kubectl create -f hello-world-create.yaml
   ```

3. **Or deploy using kubectl apply:**
   ```bash
   kubectl apply -f hello-world-apply.yaml
   ```

4. **Check deployment status:**
   ```bash
   kubectl get pods
   kubectl get services
   ```

**Key Concepts:**
- Pods and containers
- Services and networking
- Imperative vs declarative deployments
- Kubernetes YAML manifests

### 3. Kubernetes Scaling and Updates

**Location:** `src/K8sScaleAndUpdate/`

Learn advanced Kubernetes features:

1. **Deploy the application:**
   ```bash
   kubectl apply -f deployment.yaml
   ```

2. **Scale the deployment:**
   ```bash
   kubectl scale deployment hello-world --replicas=3
   ```

3. **Deploy with ConfigMap:**
   ```bash
   kubectl apply -f deployment-configmap-env-var.yaml
   ```

4. **Perform rolling update:**
   ```bash
   kubectl set image deployment/hello-world container-name=hello-world-k8s:v2
   ```

**Key Concepts:**
- Deployments and ReplicaSets
- Horizontal scaling
- ConfigMaps and environment variables
- Rolling updates and rollbacks
- Health checks and readiness probes

## 📖 Commands Reference

### Docker Commands
```bash
# Build image
docker build -t <image-name>:<tag> .

# Run container
docker run -p <host-port>:<container-port> <image-name>

# List containers
docker ps

# Stop container
docker stop <container-id>

# Remove image
docker rmi <image-name>
```

### Kubernetes Commands
```bash
# Apply configuration
kubectl apply -f <filename.yaml>

# Get resources
kubectl get pods|services|deployments

# Describe resource
kubectl describe pod <pod-name>

# Scale deployment
kubectl scale deployment <name> --replicas=<number>

# Update image
kubectl set image deployment/<name> <container>=<image>

# View logs
kubectl logs <pod-name>

# Delete resources
kubectl delete -f <filename.yaml>
```

## 🛠 Best Practices

### Docker
- Use multi-stage builds for production images
- Minimize image layers
- Don't run containers as root
- Use specific version tags, not `latest`
- Implement health checks

### Kubernetes
- Always specify resource limits and requests
- Use namespaces for environment separation
- Implement liveness and readiness probes
- Store sensitive data in Secrets, not ConfigMaps
- Use labels and selectors effectively

## 🔧 Troubleshooting

### Common Issues

1. **Container won't start:**
   - Check Dockerfile syntax
   - Verify base image availability
   - Review application logs

2. **Pod stuck in Pending:**
   - Check resource availability
   - Verify node capacity
   - Review scheduling constraints

3. **Service not accessible:**
   - Verify service selector matches pod labels
   - Check port configurations
   - Ensure endpoints are created

4. **Image pull errors:**
   - Verify image name and tag
   - Check registry accessibility
   - Review image pull secrets

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📜 License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- IBM Developer Skills Network for the foundational content
- Kubernetes and Docker communities for excellent documentation
- Contributors and users of this tutorial

---

**Happy Learning! 🎉**

If you find this tutorial helpful, please give it a ⭐ star and share it with others!