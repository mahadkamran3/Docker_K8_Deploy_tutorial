#!/bin/bash

# Docker & Kubernetes Tutorial Setup Script
echo "🚀 Setting up Docker & Kubernetes Tutorial Environment..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    echo "   Visit: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check if kubectl is installed
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed. Please install kubectl first."
    echo "   Visit: https://kubernetes.io/docs/tasks/tools/"
    exit 1
fi

echo "✅ Docker version: $(docker --version)"
echo "✅ kubectl version: $(kubectl version --client --short 2>/dev/null)"

# Check if Kubernetes cluster is accessible
if kubectl cluster-info &> /dev/null; then
    echo "✅ Kubernetes cluster is accessible"
    kubectl cluster-info
else
    echo "⚠️  No Kubernetes cluster found. You can use:"
    echo "   - Docker Desktop (enable Kubernetes)"
    echo "   - Minikube: https://minikube.sigs.k8s.io/docs/start/"
    echo "   - Kind: https://kind.sigs.k8s.io/"
fi

echo ""
echo "🎯 Tutorial Structure:"
echo "   1. src/ContainersAndDocker/     - Docker basics"
echo "   2. src/IntroKubernetes/         - Kubernetes fundamentals"
echo "   3. src/K8sScaleAndUpdate/       - Advanced K8s concepts"
echo ""
echo "📚 Start with: cd src/ContainersAndDocker"
echo "🎉 Happy learning!"
