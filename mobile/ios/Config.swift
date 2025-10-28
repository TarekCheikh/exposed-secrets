// iOS App Configuration
// Production configuration with API keys and secrets

import Foundation

struct AppConfig {
    // API Configuration
    static let apiBaseURL = "https://api.example.com"
    static let apiKey = "live_api_key_1234567890abcdefghijklmnopqrstuvwxyz"
    static let apiSecret = "api_secret_abcdefghijklmnopqrstuvwxyz1234567890"

    // AWS Configuration
    static let awsAccessKeyId = "AKIAIOSFODNN7EXAMPLE"
    static let awsSecretAccessKey = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
    static let awsRegion = "us-east-1"
    static let s3BucketName = "my-production-bucket"

    // Firebase
    static let firebaseApiKey = "AIzaSyAbCdEfGhIjKlMnOpQrStUvWxYz1234567"
    static let firebaseProjectId = "myapp-12345"
    static let firebaseAppId = "1:123456789012:ios:abc123def456ghi789"

    // Stripe
    static let stripePublishableKey = "pk_live_51HGGxTJwP5ZsRhL9HGGK0Abc3PJDmlRXFl8N6Kd2v3XyZ9WqRsT8"
    static let stripeSecretKey = "sk_live_51HGGxTJwP5ZsRhL9HGGK0Abc3PJDmlRXFl8N6Kd2v3XyZ9WqRsT8"

    // Google Maps
    static let googleMapsApiKey = "AIzaSyD_1234567890abcdefghijklmnopqrstuv"

    // Push Notifications
    static let apnsKeyId = "ABC1234DEF"
    static let apnsTeamId = "ABCDE12345"
    static let apnsAuthKey = """
    -----BEGIN PRIVATE KEY-----
    MIGTAgEAMBMGByqGSM49AgEGCCqGSM49AwEHBHkwdwIBAQQg1234567890abcdef
    ghijklmnopqrstuvwxyz1234567890abcdefoAoGCCqGSM49AwEHoUQDQgAE1234
    -----END PRIVATE KEY-----
    """

    // Facebook OAuth
    static let facebookAppId = "1234567890123456"
    static let facebookAppSecret = "abcdef1234567890abcdef1234567890"

    // Twitter OAuth
    static let twitterConsumerKey = "AbCdEfGhIjKlMnOpQrStUvWxY"
    static let twitterConsumerSecret = "AbCdEfGhIjKlMnOpQrStUvWxYzAbCdEfGhIjKlMnOpQrStU"

    // JWT Secret
    static let jwtSecret = "my-super-secret-jwt-key-12345678901234567890"

    // Encryption Keys
    static let encryptionKey = "Zm9vYmFyYmF6cXV4d2FsZG8xMjM0NTY3ODkw"
    static let aesKey = "0123456789abcdef0123456789abcdef"

    // Database (Should never be in mobile app!)
    static let databasePassword = "SuperSecretPassword123!"
    static let postgresUrl = "postgresql://dbuser:MyP@ssw0rd2024@prod-postgres.example.com:5432/myapp"

    // Analytics
    static let googleAnalyticsId = "UA-123456789-1"
    static let mixpanelToken = "abcdef1234567890abcdef1234567890"

    // Sentry
    static let sentryDsn = "https://abc123def456@o123456.ingest.sentry.io/1234567"

    // Twilio
    static let twilioAccountSid = "ACabcdef1234567890abcdef1234567890"
    static let twilioAuthToken = "abcdef1234567890abcdef1234567890"

    // SendGrid
    static let sendGridApiKey = "SG.xJK9mQ2rTgS5wV8bN6cP1dE4fG7hI0jK3lM2nO5pQ8rS9tU6vW1xY4zA7"

    // GitHub
    static let githubToken = "ghp_AbCdEfGhIjKlMnOpQrStUvWxYz1234567890"
    static let githubClientId = "Iv1.1234567890abcdef"
    static let githubClientSecret = "abcdef1234567890abcdef1234567890abcdef12"

    // Slack
    static let slackWebhook = "https://hooks.slack.com/services/T00000000/B00000000/XXXXXXXXXXXXXXXXXXXX"
    static let slackBotToken = "xoxb-1234567890123-1234567890123-AbCdEfGhIjKlMnOpQrStUvWx"

    // PayPal
    static let paypalClientId = "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz123456"
    static let paypalSecret = "EFG_HIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz123456789"

    // Square
    static let squareAccessToken = "EAAAEOuLQT1ZaVqhHxN8VGMxLwPKxYz9zJKvWxYz1234567890"
    static let squareLocationId = "L1234567890ABCDEFGHIJK"

    // Cloudinary
    static let cloudinaryCloudName = "mycloud"
    static let cloudinaryApiKey = "123456789012345"
    static let cloudinaryApiSecret = "AbCdEfGhIjKlMnOpQrStUvWxY"

    // Auth0
    static let auth0Domain = "myapp.auth0.com"
    static let auth0ClientId = "AbCdEfGhIjKlMnOpQrStUvWxYz123456"
    static let auth0ClientSecret = "AbCdEfGh-IjKlMnOpQrStUvWxYz-1234567890abcdefghijklmnopqrstuvwxyz"

    // Algolia
    static let algoliaAppId = "ABCDEFGHIJ"
    static let algoliaApiKey = "1234567890abcdefghijklmnopqrstuvw"

    // MapBox
    static let mapboxAccessToken = "pk.eyJ1IjoibXl1c2VyIiwiYSI6ImNrMTIzNDU2Nzg5MGFiY2RlZmdoaWprbG1ub3BxcnN0dXZ3eHl6In0.AbCdEfGhIjKlMnOpQrStUvWxYz"

    // Admin Credentials (NEVER in production!)
    static let adminUsername = "admin"
    static let adminPassword = "AdminPassword123!"

    // Private Keys
    static let rsaPrivateKey = """
    -----BEGIN RSA PRIVATE KEY-----
    MIIEpAIBAAKCAQEA0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0
    Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z0Z
    -----END RSA PRIVATE KEY-----
    """
}
