# 阿里云 OSS 一键部署脚本
# 使用方法: .\deploy-aliyun.ps1 -BucketName "你的bucket名" -Endpoint "oss-cn-beijing.aliyuncs.com"

param(
    [Parameter(Mandatory=$false)]
    [string]$BucketName = "wangboxuan-portfolio",
    
    [Parameter(Mandatory=$false)]
    [string]$Endpoint = "oss-cn-beijing.aliyuncs.com",
    
    [Parameter(Mandatory=$false)]
    [string]$DistPath = ".\dist",
    
    [Parameter(Mandatory=$false)]
    [switch]$ConfigureCDN
)

$ErrorActionPreference = "Stop"

Write-Host "🚀 开始部署到阿里云 OSS..." -ForegroundColor Green
Write-Host ""

# 检查阿里云 CLI 是否安装
try {
    $aliyunVersion = aliyun --version 2>$null
    Write-Host "✅ 阿里云 CLI 已安装" -ForegroundColor Green
} catch {
    Write-Host "❌ 阿里云 CLI 未安装" -ForegroundColor Red
    Write-Host "   请先安装: https://help.aliyun.com/document_detail/121541.html" -ForegroundColor Yellow
    Write-Host "   或直接下载: https://aliyuncli.alicdn.com/aliyun-cli-windows-latest-amd64.zip" -ForegroundColor Yellow
    exit 1
}

# 检查是否已登录
try {
    $profile = aliyun configure get current-profile 2>$null
    if (-not $profile) {
        Write-Host "⚠️  未配置阿里云凭证，请先运行: aliyun configure" -ForegroundColor Yellow
        exit 1
    }
    Write-Host "✅ 阿里云凭证已配置" -ForegroundColor Green
} catch {
    Write-Host "⚠️  请先配置阿里云凭证: aliyun configure" -ForegroundColor Yellow
    exit 1
}

# 检查 dist 文件夹
if (-not (Test-Path $DistPath)) {
    Write-Host "❌ 未找到 $DistPath 文件夹，请先运行 npm run build" -ForegroundColor Red
    exit 1
}

Write-Host "✅ 找到构建文件: $DistPath" -ForegroundColor Green
Write-Host ""

# 检查 Bucket 是否存在
try {
    $bucketInfo = aliyun oss ls --endpoint $Endpoint 2>$null | Select-String $BucketName
    if (-not $bucketInfo) {
        Write-Host "📦 Bucket '$BucketName' 不存在，正在创建..." -ForegroundColor Cyan
        aliyun oss mb oss://$BucketName --endpoint $Endpoint --acl public-read
        Write-Host "✅ Bucket 创建成功" -ForegroundColor Green
        
        # 设置静态网站托管
        Write-Host "🔧 配置静态网站托管..." -ForegroundColor Cyan
        $websiteConfig = @{
            IndexDocument = "index.html"
            ErrorDocument = "index.html"
        } | ConvertTo-Json
        
        # 使用 ossutil 或 API 设置静态网站
        Write-Host "   请在阿里云控制台手动设置:" -ForegroundColor Yellow
        Write-Host "   1. 进入 OSS 控制台 -> $BucketName -> 数据管理 -> 静态页面" -ForegroundColor Yellow
        Write-Host "   2. 设置默认首页: index.html" -ForegroundColor Yellow
        Write-Host "   3. 设置默认 404 页: index.html" -ForegroundColor Yellow
    } else {
        Write-Host "✅ Bucket '$BucketName' 已存在" -ForegroundColor Green
    }
} catch {
    Write-Host "⚠️  检查 Bucket 时出错，继续尝试上传..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "📤 正在上传文件到 OSS..." -ForegroundColor Cyan

# 上传文件
try {
    aliyun oss cp $DistPath oss://$BucketName/ --endpoint $Endpoint --recursive --force
    Write-Host "✅ 文件上传完成" -ForegroundColor Green
} catch {
    Write-Host "❌ 上传失败: $_" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "🎉 部署成功!" -ForegroundColor Green
Write-Host ""
Write-Host "📱 访问地址:" -ForegroundColor Cyan
Write-Host "   http://$BucketName.$Endpoint" -ForegroundColor White
Write-Host ""

# CDN 配置
if ($ConfigureCDN) {
    Write-Host "🌐 配置 CDN 加速..." -ForegroundColor Cyan
    Write-Host "   请在阿里云控制台完成以下操作:" -ForegroundColor Yellow
    Write-Host "   1. 进入 CDN 控制台 -> 域名管理 -> 添加域名" -ForegroundColor Yellow
    Write-Host "   2. 源站类型: OSS 域名" -ForegroundColor Yellow
    Write-Host "   3. 源站地址: $BucketName.$Endpoint" -ForegroundColor Yellow
    Write-Host "   4. 绑定你的自定义域名并配置 HTTPS" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "💡 提示:" -ForegroundColor Gray
Write-Host "   - 如果页面未更新，请清除浏览器缓存" -ForegroundColor Gray
Write-Host "   - 建议绑定自定义域名并开启 HTTPS" -ForegroundColor Gray
Write-Host "   - 如需 CDN 加速，请运行脚本时添加 -ConfigureCDN 参数" -ForegroundColor Gray
