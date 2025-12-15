# hoppscotch-docker
用于快速构建self-host模式的hoppscotch,使用Mailcatcher做认证



# 目录结构说明

hoppscotch-docker/
├── .env   #hoppscotch环境配置，包含数据库地址、密钥、mailer配置
├── docker-compose.yml #启动配置

├── hoppscotch-extension.zip #chrome的hoppscotch代理扩展，可以官网下载，也可以直接用

├── init-db.sql #数据库修改脚本，hoppscotch主进程启动前，必须先执行该sql，否则无法启动mail模块
└── README.md

# 使用修改点

1. env文件修改DATABASE_URL，当前默认用户postgres，密码a123456，建议修改账号密码，host.docker.internal不要修改

2. docker-compose.yml修改postgres相关的账号密码配置

   替换C:\project\postgres\data为本机地址或其他地址

   替换C:\project\hoppscotch\config为本机地址或其他地址

# 使用指南

1. 启动，在docker环境，直接docker compose up -d

2. 启动成功后，访问localhost:3100

   ![](.\image\admin.png)

3. 配置邮件服务器

   ![](.\image\smtp.png)

   ![](.\image\configuresmtp.png)

   ![](.\image\configurecomplete.png)

4. 发送魔法数邮件到邮件服务器

   ![](.\image\logindashboard.png)

   ![](.\image\magicink.png)

5. 打开邮件服务器

   访问localhost:1090，选择邮件，点击Sign in to Hoppscotch

   ![](.\image\signtohopp.png)

6. 跳转到hoppscotch的管理端

   这边可以做邀请新用户之类的操作

   ![](.\image\dashboard.png)

7. 登录hoppscotch

   访问localhost:3000

   ![](.\image\loginhopp.png)

8. 配置浏览器代理

   chrome扩展搜索hoppscotch或者解压hoppscotch-extension.zip，然后手动加载扩展

   如果要弄扩展包，可以自行下载代码打包https://github.com/hoppscotch/hoppscotch-extension

   代理配置localhost:3000

   左下角选择Browser extension:v0.37

   ![](.\image\configureproxy.png)

9. 发起请求

   ![](.\image\request.png)



