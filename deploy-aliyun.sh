#!/bin/bash
# 阿里云 OSS 一键部署脚本 (Linux/Mac)
# 使用方法: ./deploy-aliyun.sh [bucket名] [endpoint]

set -e

BUCKET_NAME="${1:-wangboxuan-portfolio}"
ENDPOINT="${2:-oss-cn-beijing.aliyuncs.com}"
DIST_PATH="./dist"

echo "🚀 开始部署到阿里云 OSS..."
echo ""

# 检查阿里云 CLI
if ! command -v aliyun &> /dev/null; then
    echo "❌ 阿里云 CLI 未安装"
    echo "   请先安装: https://help.aliyun.com/document_detail/121541.html"
    exit 1
fi

echo "✅ 阿里云 CLI 已安装"

# 检查凭证
if ! aliyun configure get current-profile &> /dev/null; then
    echo "⚠️  未配置阿里云凭证，请先运行: aliyun configure"
    exit 1
fi

echo "✅ 阿里云凭证已配置"

# 检查 dist 文件夹
if [ ! -d "$DIST_PATH" ]; then
    echo "❌ 未找到 $DIST_PATH 文件夹，请先运行 npm run build"
    exit 1
fi

echo "✅ 找到构建文件: $DIST_PATH"
echo ""

# 检查并创建 Bucket
if ! aliyun oss ls --endpoint "$ENDPOINT" 2>/dev/null | grep -q "$BUCKET_NAME"; then
    echo "📦 Bucket '$BUCKET_NAME' 不存在，正在创建..."
    aliyun oss mb "oss://$BUCKET_NAME" --endpoint "$ENDPOINT" --acl public-read
    echo "✅ Bucket 创建成功"
    echo ""
    echo "🔧 请在阿里云控制台配置静态网站托管:"
    echo "   1. 进入 OSS 控制台 -> $BUCKET_NAME -> 数据管理 -> 静态页面"
    echo "   2. 设置默认首页: index.html"
    echo "   3. 设置默认 404 页: index.html"
else
    echo "✅ Bucket '$BUCKET_NAME' 已存在"
fi

echo ""
echo "📤 正在上传文件到 OSS..."

# 上传文件
aliyun oss cp "$DIST_PATH" "oss://$BUCKET_NAME/" --endpoint "$ENDPOINT" --recursive --force

echo "✅ 文件上传完成"
echo ""
echo "🎉 部署成功!"
echo ""
echo "📱 访问地址:"
echo "   http://$BUCKET_NAME.$ENDPOINT"
echo ""
echo "💡 提示:"
echo "   - 如果页面未更新，请清除浏览器缓存"
echo "   - 建议绑定自定义域名并开启 HTTPS"
echo "   - 如需 CDN 加速，请在阿里云控制台配置"
