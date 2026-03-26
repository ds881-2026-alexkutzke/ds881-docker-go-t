#!/bin/bash

IMAGE_NAME="calculadora-go"
CONTAINER_NAME="calculadora-api"
PORT="8080"

docker build -t $IMAGE_NAME -f thiagocordeiro.Dockerfile .

docker rm -f $CONTAINER_NAME 2>/dev/null || true

docker run -d -p $PORT:$PORT --name $CONTAINER_NAME $IMAGE_NAME