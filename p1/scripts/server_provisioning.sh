#!/bin/bash

set -e

echo "Installing dependencies..."

apt-get update
apt-get install -y curl ca-certificates

mkdir -p /etc/rancher/k3s

echo "Installing K3s Server..."

cp ~/Inception_Of_Things/p1/confs/config.yaml /etc/rancher/k3s/config.yaml

curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="server --node-ip 192.168.56.110" sh -

echo "Waiting for K3s..."

until systemctl is-active --quiet k3s; do
    sleep 2
done

until kubectl get nodes >/dev/null 2>&1; do
    sleep 2
done

echo "Exporting K3s token..."

cp /var/lib/rancher/k3s/server/node-token /vagrant/.k3s-token

chmod 644 /vagrant/.k3s-token

echo "K3s Server installation completed!"
