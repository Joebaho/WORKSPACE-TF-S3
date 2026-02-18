#!/bin/bash

set -e

echo "🚀 Initialsing the Terraform Config"
cd terraform
terraform init

echo "✅ Creating and applying Dev Env"
terraform workspace new dev
terraform apply -auto-approve

echo "✅ Creating and applying Stage Env"
terraform workspace new stage
terraform apply --auto-approve

echo "✅ Creating and applying Prod Env"
terraform workspace new prod
terraform apply --auto-approve
