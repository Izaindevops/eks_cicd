#!/bin/bash

set -e  # Exit on error

# Ensure correct permissions
echo "🔧 Setting directory and file permissions..."
sudo chown -R $USER:$USER .
chmod +x deploy.sh

# Build and run both versions
echo "🐳 Starting Blue version..."
docker-compose -f docker-compose.blue.yml up -d --build

echo "🐳 Starting Green version..."
docker-compose -f docker-compose.green.yml up -d --build

# Wait for health check
echo "🩺 Waiting for containers to become healthy..."
sleep 10

blue_health=$(docker inspect --format='{{.State.Health.Status}}' app-blue || echo "unhealthy")
green_health=$(docker inspect --format='{{.State.Health.Status}}' app-green || echo "unhealthy")

# Decide which version to use based on health
echo "🔁 Selecting active version..."
if [[ "$green_health" == "healthy" ]]; then
    ACTIVE="green"
elif [[ "$blue_health" == "healthy" ]]; then
    ACTIVE="blue"
else
    echo "❌ Both blue and green containers are unhealthy!"
    exit 1
fi

# Update nginx.conf dynamically
echo "📝 Generating nginx.conf for $ACTIVE version..."

cat > nginx.conf <<EOF
events {}
http {
    server {
        listen 80;

        location / {
            proxy_pass http://$ACTIVE:3000;
        }
    }
}
EOF

# Run NGINX container
echo "🚀 Starting nginx reverse proxy to route to $ACTIVE version..."
docker-compose -f docker-compose.nginx.yml up -d --force-recreate

echo "✅ Deployment complete!"
echo "🌐 App is live at: http://localhost"
