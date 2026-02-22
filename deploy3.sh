#!/bin/bash

echo "========== 麻将PWA一键部署 =========="

# 修复权限问题
git config --global --add safe.directory '/storage/emulated/0/解压/麻将'

# 安装git
echo "[1/5] 检查git..."
if ! command -v git &> /dev/null; then
    pkg install git -y
fi

# 配置
echo "[2/5] 配置git..."
git config --global user.name "tzfwkx"
git config --global user.email "18657591216@163.com"

# 初始化
echo "[3/5] 初始化仓库..."
git init
git add .
git commit -m "麻将PWA $(date '+%Y%m%d')" || echo "已提交过，继续..."

# 连接远程（使用手机号）
echo "[4/5] 连接Gitee..."
git remote remove origin 2>/dev/null
git remote add origin https://18657591216@gitee.com/tzfwkx/676729560.git

# 推送
echo "[5/5] 推送代码..."
echo "提示：Username 输入 18657591216"
echo "      Password 输入你的Gitee密码"
git branch -M master
git push -u origin master -f

echo ""
echo "========== 部署完成！=========="
echo "请访问: https://gitee.com/tzfwkx/676729560"
echo "然后点击: 服务 -> Gitee Pages -> 启动"
