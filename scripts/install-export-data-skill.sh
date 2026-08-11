#!/usr/bin/env bash
# 出口数据 Skill 安装脚本（纯 curl 下载，无 git 依赖）
# 用法: bash <(curl -sL https://raw.githubusercontent.com/linhaolin1/export-data-skills/master/scripts/install-export-data-skill.sh)
set -e

SKILL_DIR="${HOME}/.claude/skills/export-data"
# 下载源：jsdelivr CDN（国内可达）优先，raw.githubusercontent 备用
URLS=(
  "https://cdn.jsdelivr.net/gh/linhaolin1/export-data-skills@master"
  "https://raw.githubusercontent.com/linhaolin1/export-data-skills/master"
)

fetch_file() { # fetch_file <相对路径> <输出文件>
  local rel="$1" out="$2"
  for base in "${URLS[@]}"; do
    if curl -fsSL --connect-timeout 8 "${base}/${rel}" -o "${out}"; then
      return 0
    fi
  done
  return 1
}

echo "=============================================="
echo "  出口数据 Skill 安装器"
echo "=============================================="
echo ""
echo "安装前请先完成注册（未注册也能继续安装，使用时再引导注册）："
echo "  1. 注册: https://export-data.cn/register"
echo "  2. 创建 API Key: https://export-data.cn/api-console"
echo ""

mkdir -p "${SKILL_DIR}/scripts"

echo "[1/3] 下载 Skill 定义..."
if ! fetch_file "claude-skill/export-data/SKILL.md" "${SKILL_DIR}/SKILL.md"; then
  echo "❌ 下载失败，请检查网络后重试" >&2
  exit 1
fi

echo "[2/3] 下载查询脚本..."
fetch_file "claude-skill/export-data/scripts/query.sh" "${SKILL_DIR}/scripts/query.sh" || true
chmod +x "${SKILL_DIR}/scripts/query.sh" 2>/dev/null || true

echo "[3/3] 校验..."
if [ -s "${SKILL_DIR}/SKILL.md" ]; then
  echo ""
  echo "✅ 安装成功！Skill 已安装到 ${SKILL_DIR}"
  echo ""
  echo "下一步："
  echo "  1. 重启 Claude Code / Claude Desktop"
  echo "  2. 设置 API Key 环境变量: export EXPORT_DATA_API_KEY=sk-你的Key"
  echo "     （Key 获取: 注册 https://export-data.cn/register → 控制台创建）"
  echo "  3. 提问示例: \"查一下 2025 年中国对美国的出口数据\""
  echo ""
  echo "完整文档: https://github.com/linhaolin1/export-data-skills"
else
  echo "❌ 安装失败，请手动安装:" >&2
  echo "  git clone https://github.com/linhaolin1/export-data-skills.git" >&2
  echo "  cp -r export-trade-platform/claude-skill/export-data ~/.claude/skills/" >&2
  exit 1
fi
