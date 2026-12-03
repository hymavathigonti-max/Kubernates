#!/bin/bash
set -e

# Update and install Docker
sudo apt update && sudo apt install -y docker.io curl
sudo usermod -aG docker $USER

# Install Minikube
curl -LO https://googleapis.com
sudo install minikube-linux-amd64 /usr/local/bin/minikube && rm minikube-linux-amd64

# Install kubectl
curl -sSLO "https://k8s.io(curl -L -s https://k8s.io)/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/kubectl

# Start Minikube with Docker driver
minikube start --driver=docker
