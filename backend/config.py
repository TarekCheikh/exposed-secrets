"""
Backend Configuration
Production configuration file with database and API credentials
"""

import os

# AWS Credentials
AWS_ACCESS_KEY_ID = "AKIAIOSFODNN7EXAMPLE"
AWS_SECRET_ACCESS_KEY = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
AWS_REGION = "us-east-1"
AWS_ACCOUNT_ID = "123456789012"

# Database Configuration
DATABASE_CONFIG = {
    'host': 'prod-mysql.example.com',
    'port': 3306,
    'user': 'admin',
    'password': 'SuperSecretPassword123!',
    'database': 'production_db',
    'connection_string': 'mysql://admin:SuperSecretPassword123!@prod-mysql.example.com:3306/production_db'
}

# PostgreSQL Connection
POSTGRES_URI = "postgresql://dbuser:MyP@ssw0rd2024@prod-postgres.example.com:5432/myapp?sslmode=require"

# MongoDB Connection
MONGO_URI = "mongodb://mongouser:M0ng0P@ss123@prod-mongo.example.com:27017/myapp?authSource=admin"

# Redis Configuration
REDIS_PASSWORD = "redis-secret-password-12345"
REDIS_URL = f"redis://:{REDIS_PASSWORD}@prod-redis.example.com:6379/0"

# API Keys - Third Party Services
STRIPE_SECRET_KEY = "sk_live_51HGGxTJwP5ZsRhL9HGGK0Abc3PJDmlRXFl8N6Kd2v3XyZ9WqRsT8"
STRIPE_PUBLISHABLE_KEY = "pk_live_51HGGxTJwP5ZsRhL9HGGK0Abc3PJDmlRXFl8N6Kd2v3XyZ9WqRsT8"

SENDGRID_API_KEY = "SG.xJK9mQ2rTgS5wV8bN6cP1dE4fG7hI0jK3lM2nO5pQ8rS9tU6vW1xY4zA7"

TWILIO_ACCOUNT_SID = "ACabcdef1234567890abcdef1234567890"
TWILIO_AUTH_TOKEN = "abcdef1234567890abcdef1234567890"

SLACK_WEBHOOK_URL = "https://hooks.slack.com/services/T00000000/B00000000/XXXXXXXXXXXXXXXXXXXX"
SLACK_BOT_TOKEN = "xoxb-1234567890123-1234567890123-AbCdEfGhIjKlMnOpQrStUvWx"

# GitHub Token
GITHUB_PERSONAL_ACCESS_TOKEN = "ghp_AbCdEfGhIjKlMnOpQrStUvWxYz1234567890"

# Google Cloud
GOOGLE_API_KEY = "AIzaSyD1234567890abcdefghijklmnopqrstuv"
GCP_SERVICE_ACCOUNT_KEY = """{
  "type": "service_account",
  "project_id": "my-project-123456",
  "private_key_id": "abcdef1234567890abcdef1234567890abcdef12",
  "private_key": "-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC\\n-----END PRIVATE KEY-----\\n",
  "client_email": "service-account@my-project-123456.iam.gserviceaccount.com",
  "client_id": "123456789012345678901",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token"
}"""

# Azure Credentials
AZURE_STORAGE_ACCOUNT_NAME = "mystorageaccount"
AZURE_STORAGE_ACCOUNT_KEY = "DefaultEndpointsProtocol=https;AccountName=mystorageaccount;AccountKey=abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ==;EndpointSuffix=core.windows.net"
AZURE_CLIENT_SECRET = "abc~DEF123.ghi456-JKL789_mno012"

# JWT Configuration
JWT_SECRET_KEY = "my-super-secret-jwt-key-12345678901234567890"
JWT_ALGORITHM = "HS256"
JWT_EXPIRATION = 3600

# Application Secret Keys
SECRET_KEY = "django-insecure-abc123def456ghi789jkl012mno345pqr678stu901vwx234yz"
FLASK_SECRET_KEY = "flask_secret_key_abc123def456ghi789jkl012"

# Payment Gateways
PAYPAL_CLIENT_ID = "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz123456"
PAYPAL_CLIENT_SECRET = "EFG_HIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz123456789"

SQUARE_ACCESS_TOKEN = "EAAAEOuLQT1ZaVqhHxN8VGMxLwPKxYz9zJKvWxYz1234567890"
SQUARE_LOCATION_ID = "L1234567890ABCDEFGHIJK"

# Email Service
MAILGUN_API_KEY = "key-1234567890abcdefghijklmnopqrstuv"
MAILGUN_DOMAIN = "mg.example.com"

# SMS Services
NEXMO_API_KEY = "abcd1234"
NEXMO_API_SECRET = "AbCdEfGhIjKlMnOp"

# Analytics
GOOGLE_ANALYTICS_ID = "UA-123456789-1"
MIXPANEL_TOKEN = "abcdef1234567890abcdef1234567890"

# Social Media OAuth
FACEBOOK_APP_ID = "1234567890123456"
FACEBOOK_APP_SECRET = "abcdef1234567890abcdef1234567890"

TWITTER_API_KEY = "AbCdEfGhIjKlMnOpQrStUvWxY"
TWITTER_API_SECRET = "AbCdEfGhIjKlMnOpQrStUvWxYzAbCdEfGhIjKlMnOpQrStU"
TWITTER_ACCESS_TOKEN = "1234567890123456789-AbCdEfGhIjKlMnOpQrStUvWxY"
TWITTER_ACCESS_SECRET = "AbCdEfGhIjKlMnOpQrStUvWxYzAbCdEfGhIjKl"

# Encryption Keys
ENCRYPTION_KEY = "Zm9vYmFyYmF6cXV4d2FsZG8xMjM0NTY3ODkw"  # Base64 encoded key
AES_KEY = "0123456789abcdef0123456789abcdef"

# API Authentication
API_KEY = "api_key_1234567890abcdefghijklmnopqrstuvwxyz"
API_SECRET = "api_secret_abcdefghijklmnopqrstuvwxyz1234567890"

# Webhooks
WEBHOOK_SECRET = "whsec_1234567890abcdefghijklmnopqrstuvwxyz"

# Feature Flags
LAUNCHDARKLY_SDK_KEY = "sdk-1234abcd-5678-90ef-ghij-klmnopqrstuv"

# Error Tracking
SENTRY_DSN = "https://abc123def456@o123456.ingest.sentry.io/1234567"

# NPM Token (for publishing)
NPM_TOKEN = "npm_1234567890abcdefghijklmnopqrstuvwxyz"

# Docker Hub
DOCKER_USERNAME = "myuser"
DOCKER_PASSWORD = "MyDockerPassword123!"

# Heroku
HEROKU_API_KEY = "abcdefgh-1234-5678-90ab-cdefghijklmn"

# Terraform Cloud
TF_CLOUD_TOKEN = "AtlasV1.abcdefghijklmnopqrstuvwxyz1234567890"

# Shopify
SHOPIFY_API_KEY = "abcdef1234567890abcdef1234567890"
SHOPIFY_API_SECRET = "shpss_abcdef1234567890abcdef1234567890"

# Discord Bot
DISCORD_BOT_TOKEN = "MTIzNDU2Nzg5MDEyMzQ1Njc4.GhIjKl.MnOpQrStUvWxYzAbCdEfGhIjKlMnOpQrStUv"
DISCORD_CLIENT_SECRET = "AbCdEfGhIjKlMnOpQrStUvWxYz1234567890"

# Slack App
SLACK_CLIENT_ID = "1234567890123.1234567890123"
SLACK_CLIENT_SECRET = "abcdef1234567890abcdef1234567890"
SLACK_SIGNING_SECRET = "abcdef1234567890abcdef1234567890"

# Private Keys (RSA)
RSA_PRIVATE_KEY = """-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEA0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0
Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z
AgMBAAECggEAB1B2B3B4B5B6B7B8B9B0B1B2B3B4B5B6B7B8B9B0B1B2B3B4B5B6
B7B8B9B0B1B2B3B4B5B6B7B8B9B0B1B2B3B4B5B6B7B8B9B0B1B2B3B4B5B6B7B8
-----END RSA PRIVATE KEY-----"""

# SSH Private Key
SSH_PRIVATE_KEY = """-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAABlwAAAAdzc2gtcn
NhAAAAAwEAAQAAAYEA0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z
-----END OPENSSH PRIVATE KEY-----"""

if __name__ == "__main__":
    print("Configuration loaded")
    print(f"Environment: production")
    print(f"Database: {DATABASE_CONFIG['host']}")
