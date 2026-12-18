# ChatRoom — 基于 SpringBoot + Netty 的即时通讯系统

一个采用 B/S 架构实现的网页版聊天室，支持群聊与私聊。系统面向千人级在线规模，单群支持 200 人消息的高并发推拉，消息类型覆盖文本、语音、图片和文件。登录采用微信扫码一键登录，无需注册；同时接入 ChatGPT 接口、IP 归属地解析、敏感词检测、消息已读未读与撤回等能力。

## 功能特性

- **单聊与群聊**：支持单聊及单群 200 人群聊的基本功能
- **微信扫码登录**：无需注册，扫码即登录
- **消息已读未读**：已读/未读列表与状态回执
- **IP 归属地解析**：展示消息发送者的 IP 属地
- **消息撤回**
- **消息标记**：基于装饰器模式实现
- **URL 小卡片**：基于责任链模式 + 适配器模式解析链接生成卡片
- **用户信息懒加载框架**
- **分布式锁注解**：基于 Redis / Redisson
- **本地消息表**：保障消息最终一致性
- **频控注解**：接口与消息频率控制
- **游标翻页工具类**
- **敏感词功能与算法**
- **消息推拉结合**：结合推送与拉取提升消息可靠性
- **自建线程池**：应对高并发访问
- **富媒体消息**：文本、语音、图片、文件
- **AI 对话**：接入 ChatGPT / ChatGLM2 接口（默认关闭）

## 技术栈

### 后端

| 类别 | 技术 |
| --- | --- |
| 核心框架 | Spring Boot 2.6.7、Java 8 |
| 网络通信 | Netty 4.1.76.Final（WebSocket 即时通讯） |
| 数据层 | MySQL 8.0、MyBatis-Plus 3.4.0 |
| 缓存 / 分布式锁 | Redis、Redisson 3.17.1 |
| 消息队列 | RocketMQ（消息推拉结合） |
| 对象存储 | MinIO 8.4.5 |
| 鉴权 | JWT 0.9.1 |
| 微信登录 | weixin-java-mp 4.4.0 |
| 工具库 | Hutool 5.8.18、Jsoup 1.15.3、OkHttp 4.8.1、Lombok |
| 接口文档 | Knife4j（`/doc.html`） |

后端为 Maven 多模块工程：

```
ChatRoom/
├── chatroom-server/                  # 服务端主程序
└── chatroom-tools/
    ├── chatroom-common-starter/      # 公共模块
    ├── chatroom-frequency-control/   # 频控注解
    ├── chatroom-oss-starter/         # 对象存储
    ├── chatroom-tools-redis/         # Redis / 分布式锁
    └── chatroom-transaction/         # 本地消息表 / 事务
```

### 前端

| 类别 | 技术 |
| --- | --- |
| 框架 | Vue 3.3.4、TypeScript 5.1.6 |
| 构建 | Vite 4.4.11 |
| UI | Element Plus 2.3.14 |
| 状态管理 | Pinia 2.1.6（含持久化插件） |
| 路由 | Vue Router 4.2.5 |
| 请求库 | Alova 2.13.1 |
| 播放器 | xgplayer |
| 样式 | Sass |
| 代码规范 | ESLint、Prettier、Stylelint、Husky、commitlint |

## 目录结构

```
程序及源代码/
├── 源码说明书.docx                  # 项目源码说明书
├── 数据库导出/
│   └── chatroom.sql                 # 数据库建表脚本
├── 测试截图/
│   ├── http压力测试.png
│   ├── WebSocket压力测试.png
│   └── 接口测试文档.png
└── 源代码文件夹/
    ├── ChatRoom/                    # 后端（Maven 多模块）
    └── chatnow-Web/                 # 前端（Vue 3 + Vite）
```

## 环境要求

- JDK 8
- Maven 3.x
- Node.js >= 16.16.0，pnpm >= 8.4（也支持 npm）
- MySQL 8.0
- Redis
- RocketMQ
- MinIO
- 内网穿透工具（如 cpolar，微信登录回调需要）

## 快速开始

### 1. 初始化数据库

将 `数据库导出/chatroom.sql` 导入本地 MySQL，创建 `chatroom` 数据库及表结构。

### 2. 配置后端

编辑 `源代码文件夹/ChatRoom/chatroom-server/src/main/resources/application-dev.properties`，填入本地环境参数：

```properties
# MySQL
chatroom.mysql.ip=YOUR_MYSQL_HOST
chatroom.mysql.port=3306
chatroom.mysql.db=chatroom
chatroom.mysql.username=YOUR_MYSQL_USER
chatroom.mysql.password=YOUR_MYSQL_PASSWORD

# Redis
chatroom.redis.host=YOUR_REDIS_HOST
chatroom.redis.port=6379
chatroom.redis.password=YOUR_REDIS_PASSWORD

# JWT
chatroom.jwt.secret=YOUR_JWT_SECRET

# 微信公众号（微信登录）
chatroom.wx.callback=http://YOUR_DOMAIN:8080
chatroom.wx.appId=YOUR_WX_APPID
chatroom.wx.secret=YOUR_WX_SECRET
chatroom.wx.token=YOUR_WX_TOKEN
# chatroom.wx.aesKey=YOUR_WX_AESKEY

# MinIO 对象存储
oss.enabled=true
oss.type=minio
oss.endpoint=http://YOUR_MINIO_HOST:9002
oss.access-key=YOUR_MINIO_ACCESS_KEY
oss.secret-key=YOUR_MINIO_SECRET_KEY
oss.bucketName=YOUR_BUCKET

# RocketMQ
rocketmq.name-server=YOUR_MQ_HOST:9876
rocketmq.access-key=YOUR_MQ_ACCESS_KEY
rocketmq.secret-key=YOUR_MQ_SECRET_KEY

# AI（默认关闭）
chatroom.chatgpt.use=false
chatroom.chatgpt.uid=10001
chatroom.chatgpt.key=YOUR_CHATGPT_KEY
chatroom.chatgpt.proxyUrl=YOUR_PROXY_URL
chatroom.chatglm2.use=false
chatroom.chatglm2.url=YOUR_CHATGLM_URL
chatroom.chatglm2.uid=10002
```

> 说明：原项目使用云服务器地址，服务器到期后需改为本地搭建的 MySQL、Redis、RocketMQ、MinIO 地址。

### 3. 启动后端

在 `ChatRoom` 目录执行：

```bash
mvn clean package -DskipTests
```

然后运行主启动类 `com.sy.chatroom.server.ChatroomServerApplication`（或在 `chatroom-server` 模块下启动）。服务默认端口 `8080`，WebSocket 端口 `8090`。

### 4. 配置前端

编辑 `源代码文件夹/chatnow-Web/.env.development`，将接口地址改为本地后端地址：

```properties
VITE_API_PREFIX=http://127.0.0.1:8080
VITE_WS_URL=ws://127.0.0.1:8090
```

### 5. 启动前端

在 `chatnow-Web` 目录执行：

```bash
npm install
npm run dev
```

或使用 pnpm：

```bash
pnpm install
pnpm dev
```

浏览器访问终端输出的本地地址即可使用。

### 6. 微信登录配置（可选）

如需启用微信扫码登录：

1. 注册一个个人微信公众号，并在开发者模式中启用测试号；
2. 使用内网穿透工具（推荐 cpolar）将本地服务暴露到公网；
3. 将穿透后的 URL 填入公众号接口配置的 callback 地址；
4. 将 `appId`、`secret`、`Token`、`EncodingAESKey` 填入后端配置文件对应项。

## 接口文档

后端启动后，浏览器访问：

```
http://localhost:8080/doc.html#/home
```

可进行接口在线查看与用例测试。

## 测试

`测试截图/` 目录中包含 HTTP 压力测试、WebSocket 压力测试及接口测试的相关截图。

## 安全提示

> **重要**：请勿将真实密码、密钥等敏感信息提交到公开仓库。
>
> - 配置文件 `application-dev.properties` 与 `源码说明书.docx` 中原本包含真实的数据库密码、Redis 密码、微信 AppSecret、MinIO 密钥、RocketMQ 密钥及 ChatGPT API Key。推送到公开 GitHub 仓库前，务必替换为占位符或从版本控制中移除。
> - 建议为以上密钥新增 `.gitignore` 规则，仅提交示例配置（如 `application-dev.properties.example`）。
> - 若这些密钥曾经泄露，请及时在对应平台重置 / 轮换。
