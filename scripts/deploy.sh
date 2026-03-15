#!/bin/bash
# Azure Web Infrastructure Deployment Script
# Author: Judith Igboabuchukwu

echo "🚀 Starting Automated Deployment..."
az group create --name RG-WebInfra-Demo --location eastus

echo "📦 Deploying Scale Set with Nginx via Cloud-Init..."
az vmss create \
  --resource-group RG-WebInfra-Demo \
  --name WebInfra-VMSS \
  --image Ubuntu2204 \
  --custom-data configs/cloud-init.txt \
  --instance-count 2 \
  --generate-ssh-keys

echo "🛠️ Enabling Self-Healing (Automatic Repairs)..."
az vmss update \
  --resource-group RG-WebInfra-Demo \
  --name WebInfra-VMSS \
  --set "automaticRepairsPolicy={'enabled':true,'gracePeriod':'PT30M'}"

echo "✅ Infrastructure is Live!"
