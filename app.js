const express = require('express');
const app = express();
const port = 3000;

// 设置根路由
app.get('/', (req, res) => {
  res.send('欢迎学习 express');
});

// 启动服务器
app.listen(port, () => {
  console.log(`Express服务器运行在 http://localhost:${port}`);
});
