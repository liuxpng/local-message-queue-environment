#!/bin/bash

# 切换到项目根目录
cd "$(dirname "$0")/.." || exit

echo "Starting local development environment..."

# 检查 docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running"
    exit 1
fi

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

# 启动所有服务
$DOCKER_COMPOSE up -d

# 等待服务启动
echo "Waiting for services to be healthy..."
sleep 10

# 检查服务状态
echo "Checking service status..."
$DOCKER_COMPOSE ps

# 创建默认主题
echo "Creating default topics..."
$DOCKER_COMPOSE exec kafka /usr/bin/kafka-topics --create --if-not-exists \
    --topic test-topic \
    --bootstrap-server localhost:29092 \
    --partitions 1 \
    --replication-factor 1

echo "Environment is ready!"
echo "Services:"
echo "- RabbitMQ Management: http://localhost:15672 (admin/admin123)"
echo "- Kafdrop: http://localhost:9000"
echo "- Kafka External: localhost:9092"
echo "- Kafka Internal: kafka:29092"