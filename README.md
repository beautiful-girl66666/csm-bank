# CSM 居民储蓄业务管理系统 · Render 部署包

一个 Java 21 + Spring Boot 的 jar（前端已打进 jar），内置 H2 演示数据库，用 Docker 部署到 Render 免费实例。

账号：储户 24040105 / 123456（满山猴子我腚最红）；管理员 admin / admin123

## 部署步骤
1. 注册 GitHub → 新建仓库（Public 或 Private 均可）
2. 在仓库页点 "uploading an existing file"，把本目录里的 `Dockerfile`、`render.yaml`、`app.jar`、`data` 文件夹一起拖进去，Commit
3. 注册 Render（用 GitHub 登录）→ New + → Web Service → 选这个仓库
   - Language 选 Docker（会自动读 Dockerfile）
   - Instance Type 选 Free
4. 等 3~5 分钟构建，得到固定地址 `https://csm-bank-xxxx.onrender.com`

## 注意
- 免费实例 15 分钟无访问会休眠，再次访问首次约 30~60 秒唤醒
- 免费实例磁盘不持久，重启后数据库回到镜像内初始演示数据
