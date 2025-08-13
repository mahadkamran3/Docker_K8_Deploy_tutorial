@echo off
REM Docker & Kubernetes Tutorial Setup Script for Windows
echo 🚀 Setting up Docker ^& Kubernetes Tutorial Environment...

REM Check if Docker is installed
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker is not installed. Please install Docker first.
    echo    Visit: https://docs.docker.com/get-docker/
    exit /b 1
)

REM Check if kubectl is installed
kubectl version --client >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ kubectl is not installed. Please install kubectl first.
    echo    Visit: https://kubernetes.io/docs/tasks/tools/
    exit /b 1
)

echo ✅ Docker is installed
docker --version

echo ✅ kubectl is installed
kubectl version --client

REM Check if Kubernetes cluster is accessible
kubectl cluster-info >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Kubernetes cluster is accessible
    kubectl cluster-info
) else (
    echo ⚠️  No Kubernetes cluster found. You can use:
    echo    - Docker Desktop ^(enable Kubernetes^)
    echo    - Minikube: https://minikube.sigs.k8s.io/docs/start/
    echo    - Kind: https://kind.sigs.k8s.io/
)

echo.
echo 🎯 Tutorial Structure:
echo    1. src/ContainersAndDocker/     - Docker basics
echo    2. src/IntroKubernetes/         - Kubernetes fundamentals
echo    3. src/K8sScaleAndUpdate/       - Advanced K8s concepts
echo.
echo 📚 Start with: cd src\ContainersAndDocker
echo 🎉 Happy learning!
