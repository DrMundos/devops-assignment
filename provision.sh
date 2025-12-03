#!/bin/bash

set -e

echo "=== Updating the system ==="
sudo dnf update -y

echo "=== Installing basic tools ==="
sudo dnf install -y git curl wget nano unzip tar python3 python3-pip

echo "=== Installing Docker ==="
sudo dnf install -y docker
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker vagrant

echo "=== Installing Bazel ==="
sudo dnf install -y dnf-plugins-core
sudo dnf copr enable vbatts/bazel -y
sudo dnf install -y bazel4

echo "=== Installing k3s ==="
curl -sfL https://get.k3s.io | sudo sh -
sudo chmod 644 /etc/rancher/k3s/k3s.yaml

echo "=== Installing Helm ==="
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

echo "=== Installing container tools for Bazel ==="
sudo dnf install -y podman buildah skopeo

echo "=== Environment ready ==="
