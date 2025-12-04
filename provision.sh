#!/bin/bash
set -e

#echo "=== Fixing TLS certificates ==="
#sudo dnf install -y ca-certificates openssl curl wget
#sudo update-ca-trust force-enable
#sudo update-ca-trust extract


echo "=== Installing Docker CE ==="
sudo dnf config-manager --add-repo https://download.docker.com/linux/rhel/docker-ce.repo
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker
sudo usermod -aG docker vagrant

echo "=== Installing Bazelisk (Bazel wrapper) ==="
sudo curl -L https://github.com/bazelbuild/bazelisk/releases/latest/download/bazelisk-linux-amd64 \
    -o /usr/local/bin/bazel
sudo chmod +x /usr/local/bin/bazel

echo "=== Installing k3s ==="
curl -sfL https://get.k3s.io | sudo INSTALL_K3S_EXEC="--disable traefik" sh -

echo "=== Configuring kubectl for vagrant user ==="
sudo mkdir -p /home/vagrant/.kube
sudo cp /etc/rancher/k3s/k3s.yaml /home/vagrant/.kube/config
sudo chown vagrant:vagrant /home/vagrant/.kube/config
sudo chmod 600 /home/vagrant/.kube/config

echo "=== Installing Helm ==="
curl -fsSL https://get.helm.sh/helm-v3.14.4-linux-amd64.tar.gz -o helm.tar.gz
tar -zxvf helm.tar.gz
sudo mv linux-amd64/helm /usr/local/bin/helm
sudo chmod +x /usr/local/bin/helm
rm -rf linux-amd64 helm.tar.gz

echo "=== Provision complete! ==="
