#!/bin/bash
set -e

echo "=== Installing basic tools ==="
sudo dnf install -y git curl wget nano unzip tar python3 python3-pip dnf-plugins-core

echo "=== Installing Docker CE ==="
sudo dnf config-manager --add-repo https://download.docker.com/linux/rhel/docker-ce.repo
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker
sudo usermod -aG docker vagrant

echo "=== Installing Bazel (Bazelisk) ==="
sudo curl -L https://github.com/bazelbuild/bazelisk/releases/latest/download/bazelisk-linux-amd64 \
  -o /usr/local/bin/bazel
sudo chmod +x /usr/local/bin/bazel


echo "=== Installing k3s ==="
curl -sfL https://get.k3s.io | sudo sh -
sudo chmod 644 /etc/rancher/k3s/k3s.yaml

echo "=== Installing Helm ==="
curl -fsSL https://get.helm.sh/helm-v3.14.4-linux-amd64.tar.gz -o helm.tar.gz
tar -zxvf helm.tar.gz
sudo mv linux-amd64/helm /usr/local/bin/helm
sudo chmod +x /usr/local/bin/helm
rm -rf linux-amd64 helm.tar.gz


echo "=== Environment Ready ==="
