# Terraform Variables for Production Infrastructure
# These variables contain sensitive credentials

# AWS Credentials
aws_access_key = "AKIAIOSFODNN7EXAMPLE"
aws_secret_key = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
aws_region     = "us-east-1"
aws_account_id = "123456789012"

# Database Credentials
db_username = "admin"
db_password = "SuperSecretPassword123!"
db_name     = "production_db"
db_host     = "prod-postgres.example.com"
db_port     = 5432

# RDS Master Password
rds_master_password = "RDSMasterPassword123!"

# Redis Password
redis_auth_token = "redis-secret-password-12345"

# ElastiCache Auth Token
elasticache_auth_token = "ElasticCacheAuthToken123!"

# Application Secrets
app_secret_key = "django-insecure-abc123def456ghi789jkl012mno345pqr678stu901vwx234yz"
jwt_secret     = "my-super-secret-jwt-key-12345678901234567890"

# API Keys
stripe_secret_key  = "sk_live_51HGGxTJwP5ZsRhL9HGGK0Abc3PJDmlRXFl8N6Kd2v3XyZ9WqRsT8"
sendgrid_api_key   = "SG.xJK9mQ2rTgS5wV8bN6cP1dE4fG7hI0jK3lM2nO5pQ8rS9tU6vW1xY4zA7"
twilio_auth_token  = "abcdef1234567890abcdef1234567890"

# GitHub Token
github_token = "ghp_AbCdEfGhIjKlMnOpQrStUvWxYz1234567890"

# SSH Keys
ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z user@hostname"
ssh_private_key = <<-EOF
-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEA0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0
Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z
-----END RSA PRIVATE KEY-----
EOF

# SSL/TLS Certificates
ssl_certificate = <<-EOF
-----BEGIN CERTIFICATE-----
MIIDXTCCAkWgAwIBAgIJAKZ0Z0Z0Z0Z0MA0GCSqGSIb3DQEBCwUAMEUxCzAJBgNV
BAYTAlVTMRMwEQYDVQQIDApDYWxpZm9ybmlhMQ0wCwYDVQQKDARUZXN0MRIwEAYD
-----END CERTIFICATE-----
EOF

ssl_private_key = <<-EOF
-----BEGIN PRIVATE KEY-----
MIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC0Z0Z0Z0Z0Z0Z
0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z
-----END PRIVATE KEY-----
EOF

# Slack Webhook
slack_webhook_url = "https://hooks.slack.com/services/T00000000/B00000000/XXXXXXXXXXXXXXXXXXXX"

# Docker Registry
docker_username = "myuser"
docker_password = "MyDockerPassword123!"

# Datadog API Key
datadog_api_key = "abcdef1234567890abcdef1234567890"
datadog_app_key = "abcdef1234567890abcdef1234567890abcdef1234567890"

# New Relic
newrelic_license_key = "abcdef1234567890abcdef1234567890abcdef12"

# Sentry
sentry_dsn = "https://abc123def456@o123456.ingest.sentry.io/1234567"

# PagerDuty
pagerduty_integration_key = "abcdef1234567890abcdef1234567890"

# VPC Configuration
vpc_id     = "vpc-0123456789abcdef0"
subnet_ids = ["subnet-0123456789abcdef0", "subnet-0123456789abcdef1"]

# Tags
tags = {
  Environment = "production"
  Project     = "myapp"
  ManagedBy   = "terraform"
  Owner       = "devops@example.com"
}
