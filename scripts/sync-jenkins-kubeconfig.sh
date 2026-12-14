#!/usr/bin/env bash
set -euo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
export HOME="/home/manish_kumar"
PROJECT_DIR="/home/manish_kumar/devops-projects/cloud-native-cicd-automation-platform"

if ! /usr/local/bin/minikube status >/dev/null 2>&1; then
  echo "Minikube is not running. Start Minikube first."
  exit 1
fi

cd "$PROJECT_DIR"
/usr/bin/ansible-playbook -i ansible/inventory.ini ansible/site.yml
sudo -u jenkins kubectl get nodes
