# 🚀 阿里云部署指南

## 方式一：一键脚本部署（推荐）

### Windows PowerShell
```powershell
# 1. 确保已安装阿里云 CLI
# 下载地址: https://aliyuncli.alicdn.com/aliyun-cli-windows-latest-amd64.zip

# 2. 配置阿里云凭证（只需一次）
aliyun configure
# 输入你的 AccessKey ID 和 AccessKey Secret

# 3. 运行部署脚本
.\deploy-aliyun.ps1

# 或指定参数
.\deploy-aliyun.ps1 -BucketName "my-portfolio" -Endpoint "oss-cn-hangzhou.aliyuncs.com" -ConfigureCDN
```

### Linux/Mac
```bash
# 1. 给脚本执行权限
chmod +x deploy-aliyun.sh

# 2. 配置阿里云凭证（只需一次）
aliyun configure

# 3. 运行部署脚本
./deploy-aliyun.sh

# 或指定参数
./deploy-aliyun.sh my-portfolio oss-cn-hangzhou.aliyuncs.com
```

---

## 方式二：手动部署

### 步骤 1：创建 OSS Bucket
1. 登录 [阿里云控制台](https://www.aliyun.com/)
2. 搜索「对象存储 OSS」→ 进入控制台
3. 点击「创建 Bucket」
   - **Bucket 名称**：`wangboxuan-portfolio`（全球唯一）
   - **地域**：选择离你最近的（如华北 2 北京）
   - **读写权限**：**公共读** ⚠️
   - 其他保持默认

### 步骤 2：开启静态网站托管
1. 进入 Bucket → 左侧「数据管理」→「静态页面」
2. 点击「设置」
   - 默认首页：`index.html`
   - 默认 404 页：`index.html`（SPA 需要）
   - 保存

### 步骤 3：上传文件
**推荐：使用 OSS Browser 客户端**
1. 下载 [OSS Browser](https://help.aliyun.com/document_detail/61872.html)
2. 用 AccessKey 登录
3. 选择 Bucket，拖拽上传 `dist` 文件夹内所有文件

**或：网页上传**
1. Bucket 内点击「文件管理」→「上传文件」
2. 选择 `dist` 文件夹内所有文件

### 步骤 4：访问网站
- 临时地址：`http://wangboxuan-portfolio.oss-cn-beijing.aliyuncs.com`

---

## 🌐 CDN 加速配置（推荐）

### 步骤 1：添加 CDN 域名
1. 进入 [CDN 控制台](https://cdn.console.aliyun.com/)
2. 点击「域名管理」→「添加域名」
3. 配置：
   - **加速域名**：`www.wangboxuan.design`（你的域名）
   - **源站类型**：OSS 域名
   - **源站地址**：`wangboxuan-portfolio.oss-cn-beijing.aliyuncs.com`
   - 其他保持默认

### 步骤 2：配置 HTTPS
1. 在 CDN 域名列表找到刚添加的域名
2. 点击「配置」→「HTTPS 配置」
3. 开启 HTTPS，申请免费证书
4. 强制跳转 HTTPS：开启

### 步骤 3：域名解析
1. 进入 [域名解析控制台](https://dns.console.aliyun.com/)
2. 添加 CNAME 记录：
   - 主机记录：`www`
   - 记录类型：`CNAME`
   - 记录值：CDN 分配的 CNAME 地址（如 `www.wangboxuan.design.w.kunlunar.com`）

### 步骤 4：访问
- `https://www.wangboxuan.design`

---

## 💰 费用预估

| 项目 | 费用 |
|------|------|
| OSS 存储 | ~0.12 元/GB/月（3MB 网站几乎免费）|
| OSS 流量 | 0.24 元/GB（低流量几乎免费）|
| CDN 流量 | 0.15 元/GB（有免费额度）|
| HTTPS 证书 | 免费（阿里云提供 20 个/年）|

**预计月费用：0-5 元**

---

## ⚠️ 注意事项

1. **视频背景**：Hero 使用 Mux HLS 视频流，确保访问者网络能访问 `stream.mux.com`
2. **缓存问题**：部署后如页面未更新，清除浏览器缓存或 OSS 设置缓存规则
3. **SPA 路由**：已配置 404 指向 index.html，React Router 正常工作
4. **AccessKey 安全**：不要泄露 AccessKey Secret，建议用 RAM 子账号

---

## 📁 文件说明

| 文件 | 说明 |
|------|------|
| `deploy-aliyun.ps1` | Windows 一键部署脚本 |
| `deploy-aliyun.sh` | Linux/Mac 一键部署脚本 |
| `DEPLOY-GUIDE.md` | 本部署指南 |
| `dist/` | 构建产物（需要上传）|
| `portfolio-dist.zip` | 打包好的部署文件 |

---

## 🔧 常见问题

**Q: 上传后页面空白？**  
A: 检查是否设置了正确的默认首页（index.html）

**Q: 路由刷新 404？**  
A: 确保静态网站托管的 404 页也设置为 index.html

**Q: 视频背景不显示？**  
A: 检查网络是否能访问 `stream.mux.com`，或替换为本地视频

**Q: 如何更新网站？**  
A: 重新运行 `npm run build`，然后再次上传 dist 文件夹
