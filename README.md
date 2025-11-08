# Local Development Environment

本项目提供了一个完整的本地开发环境，包含以下服务：

- RabbitMQ (带管理界面)
- Kafka (单节点)
- ZooKeeper
- Kafdrop (Kafka UI)

## 系统要求

- Docker Engine 20.10.0 或更高版本
- Docker Compose（支持 V1 或 V2 版本）
  - V1: `docker-compose` 1.27.0 或更高版本
  - V2: `docker compose` 2.0.0 或更高版本
- 至少 4GB 可用内存
- 至少 10GB 可用磁盘空间

注：脚本会自动检测并使用可用的 Docker Compose 版本

## 快速开始

1. 配置环境变量文件（可选）：
    - 复制 `.env.example` 为 `.env`，并根据需要修改变量值。
    ```bash
    cp .env.example .env
    # 编辑 .env 文件
    ```

2. 启动环境：
    ```bash
    ./scripts/start.sh
    ```

3. 停止环境：
    ```bash
    ./scripts/stop.sh
    ```

## 服务访问

### RabbitMQ
- 管理界面: http://localhost:15672
- 默认账号: admin
- 默认密码: admin123
- AMQP端口: 5672

### Kafka
- 内部访问: kafka:29092 (容器间通信)
- 外部访问: localhost:9092 (本地开发访问)
- UI界面: http://localhost:9000 (Kafdrop)

### ZooKeeper
- 端口: 2181

## 目录结构
```
.
├── README.md            # 项目文档
├── docker-compose.yml   # Docker 服务配置
├── scripts/            # 管理脚本
│   ├── start.sh       # 启动环境
│   └── stop.sh        # 停止环境
└── .gitignore         # Git 忽略配置
```

## 环境变量

可以通过 .env 文件配置以下环境变量：

- `RABBITMQ_USER`: RabbitMQ 管理员用户名（默认：admin）
- `RABBITMQ_PASS`: RabbitMQ 管理员密码（默认：admin123）
- `RABBITMQ_VHOST`: RabbitMQ 默认虚拟主机（默认：/）

## 开发建议

1. Kafka 客户端配置
   - 在容器内部使用 `kafka:29092` 连接
   - 在宿主机使用 `localhost:9092` 连接

2. 数据持久性
   - 所有服务数据都是非持久化的
   - 重启环境会清除所有数据
   - 如需持久化，请配置 docker-compose.yml 中的 volumes

## 故障排除

1. 端口冲突
   ```bash
   # 检查端口占用
   lsof -i :5672,15672,9092,2181,9000
   ```

2. 服务健康检查
   ```bash
   # 检查服务状态
   docker compose ps
   
   # 查看服务日志
   docker compose logs [service_name]
   ```

## 注意事项

1. 此环境仅用于本地开发和测试
2. 没有配置安全特性（如 SSL/TLS）
3. 使用默认配置，不适用于生产环境

## 许可

MIT