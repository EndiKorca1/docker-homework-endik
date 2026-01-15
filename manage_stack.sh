#!/bin/bash

ENV_FILE=".env"

# Function to start the services
start_stack() {
    echo "Starting Docker Compose stack..."
    docker-compose --env-file "$ENV_FILE" up -d --build
    if [ $? -eq 0 ]; then
        echo "Docker stack started successfully."
        docker ps
    else
        echo "Failed to start Docker stack."
    fi
}

# Function to stop the services
stop_stack() {
    echo "Stopping Docker Compose stack..."
    docker-compose --env-file "$ENV_FILE" down
    if [ $? -eq 0 ]; then
        echo "Docker stack stopped successfully."
    else
        echo "Failed to stop Docker stack."
    fi
}

# Check command line arguments
case "$1" in
    up)
        start_stack
        ;;
    down)
        stop_stack
        ;;
    *)
        echo "Usage: $0 {up|down}"
        exit 1
        ;;
esac

