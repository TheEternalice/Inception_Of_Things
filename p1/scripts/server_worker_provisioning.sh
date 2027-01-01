#!/bin/bash

set -e

echo "Installing dependencies..."

apt-get update
apt-get install -y curl ca-certificates

echo "Waiting for K3s Server token..."

until [ -s /vagrant/.k3s-token ]; do
    sleep 2
done

mkdir -p /etc/rancher/k3s

cp ~/Inception_Of_Things/p1/confs/worker-config.yaml /etc/rancher/k3s/config.yaml

K3S_TOKEN=$(cat /vagrant/.k3s-token)

echo "Installing K3s Agent..."

curl -sfL https://get.k3s.io | K3S_URL="https://192.168.56.110:6443" K3S_TOKEN="$K3S_TOKEN" \
    INSTALL_K3S_EXEC="agent --node-ip 192.168.56.111" sh -

echo "K3s Worker installation completed!"
