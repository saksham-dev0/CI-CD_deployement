#!/bin/bash
set -e

APP_NAME="flask-auto-pipeline"
IMAGE_NAME="macncheese9/$APP_NAME:latest"

echo "🚀 Pulling latest image from Docker Hub..."
docker pull $IMAGE_NAME

echo "🛑 Stopping old container (if exists)..."
docker stop $APP_NAME || true
docker rm $APP_NAME || true

echo "🔍 Checking for containers using port 5001..."
PORT_CONTAINER=$(docker ps -a --filter "publish=5001" --format "{{.Names}}" | grep -v "^$" || true)
if [ ! -z "$PORT_CONTAINER" ]; then
    echo "⚠️  Found container using port 5001: $PORT_CONTAINER"
    docker stop $PORT_CONTAINER || true
    docker rm $PORT_CONTAINER || true
fi

echo "🚢 Running new container..."
docker run -d -p 5001:5001 --name $APP_NAME $IMAGE_NAME

echo "✅ Deployment completed successfully!"
