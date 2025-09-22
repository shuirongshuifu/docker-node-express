# 使用官方Node.js 20镜像作为基础镜像
FROM node:20-alpine

# 设置工作目录
WORKDIR /app

# 复制package.json和package-lock.json
COPY package*.json ./

# 安装依赖
RUN npm ci --only=production

# 复制应用代码
COPY app.js ./

# 暴露端口3000
EXPOSE 3000

# 设置启动命令
CMD ["npm", "start"]
