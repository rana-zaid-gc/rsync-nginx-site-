#!/bin/bash
#
# deploy.sh — Deploy a local static site to a remote server using rsync.
#
# Usage: ./deploy.sh
#
# This script syncs the contents of the local ./site directory to the
# web root on the remote server. rsync only transfers files that have
# changed, making deployments fast and efficient.

# ---- Configuration (edit these for your server) ----
SERVER_USER="ubuntu"                       # your server username (AWS = ubuntu, DigitalOcean = root)
SERVER_IP="13.63.161.249"                 # your server's public IP address
SSH_KEY="$HOME/Downloads/initial-key.pem"              # path to your SSH private key
LOCAL_DIR="./site/"                        # local site folder (trailing slash matters!)
REMOTE_DIR="/var/www/html/"                # Nginx web root on the server

# ---- Deploy ----
echo "Deploying site to ${SERVER_USER}@${SERVER_IP}:${REMOTE_DIR} ..."

rsync -avz --delete \
  -e "ssh -i ${SSH_KEY}" \
  "${LOCAL_DIR}" \
  "${SERVER_USER}@${SERVER_IP}:${REMOTE_DIR}"

# Check whether rsync succeeded
if [ $? -eq 0 ]; then
  echo "Deployment successful! Visit: http://${SERVER_IP}"
else
  echo "Deployment failed. Check the output above for errors."
  exit 1
fi
