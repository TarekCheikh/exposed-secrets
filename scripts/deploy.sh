#!/bin/bash
# Production Deployment Script
# Deploys application to AWS infrastructure

set -e

echo "Starting production deployment..."

# AWS Credentials
export AWS_ACCESS_KEY_ID="AKIAIOSFODNN7EXAMPLE"
export AWS_SECRET_ACCESS_KEY="wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
export AWS_DEFAULT_REGION="us-east-1"

# Database credentials
DB_HOST="prod-postgres.example.com"
DB_USER="admin"
DB_PASSWORD="SuperSecretPassword123!"
DB_NAME="production_db"

# SSH Keys for deployment
SSH_PRIVATE_KEY="-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEA0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0
Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z
-----END RSA PRIVATE KEY-----"

# API Keys
STRIPE_SECRET_KEY="sk_live_51HGGxTJwP5ZsRhL9HGGK0Abc3PJDmlRXFl8N6Kd2v3XyZ9WqRsT8"
SENDGRID_API_KEY="SG.xJK9mQ2rTgS5wV8bN6cP1dE4fG7hI0jK3lM2nO5pQ8rS9tU6vW1xY4zA7"

# GitHub Token for pulling code
GITHUB_TOKEN="ghp_AbCdEfGhIjKlMnOpQrStUvWxYz1234567890"

# Docker Hub credentials
DOCKER_USERNAME="myuser"
DOCKER_PASSWORD="MyDockerPassword123!"

# Slack notification
SLACK_WEBHOOK="https://hooks.slack.com/services/T00000000/B00000000/XXXXXXXXXXXXXXXXXXXX"

echo "Configuring AWS..."
aws configure set aws_access_key_id $AWS_ACCESS_KEY_ID
aws configure set aws_secret_access_key $AWS_SECRET_ACCESS_KEY
aws configure set region $AWS_DEFAULT_REGION

echo "Building Docker image..."
docker build -t myapp:latest .

echo "Logging into Docker Hub..."
echo $DOCKER_PASSWORD | docker login -u $DOCKER_USERNAME --password-stdin

echo "Pushing Docker image..."
docker tag myapp:latest myuser/myapp:latest
docker push myuser/myapp:latest

echo "Connecting to database..."
PGPASSWORD=$DB_PASSWORD psql -h $DB_HOST -U $DB_USER -d $DB_NAME -c "SELECT version();"

echo "Running database migrations..."
PGPASSWORD=$DB_PASSWORD psql -h $DB_HOST -U $DB_USER -d $DB_NAME < migrations/001_schema.sql

echo "Deploying to ECS..."
aws ecs update-service --cluster production --service myapp --force-new-deployment

echo "Sending Slack notification..."
curl -X POST $SLACK_WEBHOOK \
  -H 'Content-Type: application/json' \
  -d '{"text":"Deployment completed successfully!"}'

echo "Deployment complete!"
