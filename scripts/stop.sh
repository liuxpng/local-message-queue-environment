#!/bin/bash

# 切换到项目根目录
cd "$(dirname "$0")/.." || exit

echo "Stopping local development environment..."

# 检测 docker compose 命令
if docker compose version > /dev/null 2>&1; then
    DOCKER_COMPOSE="docker compose"
elif docker-compose version > /dev/null 2>&1; then
    DOCKER_COMPOSE="docker-compose"
else
    echo "Error: Neither Docker Compose V2 nor V1 is available"
    exit 1
fi

echo "Using command: $DOCKER_COMPOSE"

# 停止所有服务
$DOCKER_COMPOSE down

echo "Environment stopped successfully!"