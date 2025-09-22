命令方式

```bash
# 进入文件所在目录（前提是，镜像文件tar文件上传到了服务器上了）
cd ~

# 加载docker镜像
docker load -i docker-node-express.tar

# 查看当前有那些镜像
root@iv-ydy912e3nkay8n6x7ufo:/var/www/docker/docker-node-express# docker images
REPOSITORY            TAG       IMAGE ID       CREATED         SIZE
docker-node-express   latest    46413e20d984   8 minutes ago   138MB
root@iv-ydy912e3nkay8n6x7ufo:/var/www/docker/docker-node-express#

# 启动容器，并将容器的 3000 端口映射到服务器的 3000 端口
docker run -d -p 3000:3000 docker-node-express:latest

最后通过nginx代理

# docker的express的demo项目
location /expressDemo/ {
    proxy_pass http://localhost:3000/;
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
}
```