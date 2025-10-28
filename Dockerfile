# Production Dockerfile with exposed secrets

FROM node:18-alpine

WORKDIR /app

# Environment Variables with EXPOSED SECRETS
ENV AWS_ACCESS_KEY_ID="AKIAIOSFODNN7EXAMPLE" \
    AWS_SECRET_ACCESS_KEY="wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY" \
    AWS_DEFAULT_REGION="us-east-1" \
    DATABASE_URL="postgresql://dbuser:MyP@ssw0rd2024@prod-postgres.example.com:5432/myapp" \
    REDIS_PASSWORD="redis-secret-password-12345" \
    STRIPE_SECRET_KEY="sk_live_51HGGxTJwP5ZsRhL9HGGK0Abc3PJDmlRXFl8N6Kd2v3XyZ9WqRsT8" \
    GITHUB_TOKEN="ghp_AbCdEfGhIjKlMnOpQrStUvWxYz1234567890" \
    JWT_SECRET="my-super-secret-jwt-key-12345678901234567890" \
    SECRET_KEY="django-insecure-abc123def456ghi789jkl012mno345pqr678stu901vwx234yz"

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy application code
COPY . .

# Create config file with hardcoded credentials
RUN echo '{\
  "aws": {\
    "accessKeyId": "AKIAIOSFODNN7EXAMPLE",\
    "secretAccessKey": "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY",\
    "region": "us-east-1"\
  },\
  "database": {\
    "host": "prod-postgres.example.com",\
    "port": 5432,\
    "username": "admin",\
    "password": "SuperSecretPassword123!",\
    "database": "production_db"\
  },\
  "stripe": {\
    "secretKey": "sk_live_51HGGxTJwP5ZsRhL9HGGK0Abc3PJDmlRXFl8N6Kd2v3XyZ9WqRsT8"\
  }\
}' > /app/config/production.json

# Expose secrets in a file
RUN echo "export GITHUB_TOKEN=ghp_AbCdEfGhIjKlMnOpQrStUvWxYz1234567890" >> /root/.bashrc && \
    echo "export AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY" >> /root/.bashrc

# Build application
RUN npm run build

# Running as root (security issue!)
# Should use: USER node

EXPOSE 3000

CMD ["npm", "start"]
