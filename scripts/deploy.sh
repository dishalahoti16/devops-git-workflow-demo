#!/bin/bash
set -e

IMAGE_NAME="devops-git-workflow-demo"
TAG="v1.0.0"

echo "Building Docker image ${IMAGE_NAME}:${TAG}..."
docker build -t ${IMAGE_NAME}:${TAG} .

echo "Running container on port 8080..."
docker run -d --name devops-web -p 8080:80 ${IMAGE_NAME}:${TAG}

echo "Deployment complete!"
