# 使用官方 Go 语言轻量级镜像作为基础镜像
FROM golang:1.24-alpine

# 设置作者信息 (与重构身份一致)
LABEL author="Zachary"

# 设置工作目录
WORKDIR /app

# 安装必要的系统依赖 (如 git，因为测试环境需要 Git 历史)
RUN apk add --no-cache git

# 将当前目录下的所有文件拷贝到容器的 /app 目录下
# 包含 .git 文件夹以满足测试环境对 Git 历史的依赖
COPY . .

# 下载项目依赖
# 使用 --mount=type=cache 优化构建速度并减少镜像体积
RUN go mod download

# 构建项目 (验证代码正确性)
RUN go build -v ./...

# 由于该项目是一个 API 客户端库，没有常驻的 Web 服务端口。
# 如果未来扩展了服务功能，可以在此处 EXPOSE 对应端口。

# 默认启动命令：运行所有单元测试以验证项目存活状态
# 使用 -v 参数输出详细测试日志
CMD ["go", "test", "-v", "./..."]
