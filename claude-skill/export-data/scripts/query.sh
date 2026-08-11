#!/usr/bin/env bash
# 出口数据 API 查询助手
# 用法: ./query.sh <endpoint> [query...]
# 示例:
#   ./query.sh export-data year=2025 code=85 limit=5
#   ./query.sh export-stats code_level=4 year=2025
#   ./query.sh compare years=2024,2025
#   ./query.sh country 美国
set -euo pipefail

BASE="${EXPORT_DATA_API_BASE:-https://export-data.cn}"
API_KEY="${EXPORT_DATA_API_KEY:-}"

if [ -z "$API_KEY" ]; then
  echo "❌ 未设置 EXPORT_DATA_API_KEY 环境变量" >&2
  echo "  注册: https://export-data.cn/register" >&2
  echo "  创建 Key: https://export-data.cn/api-console" >&2
  exit 1
fi

if [ $# -lt 1 ]; then
  echo "用法: $0 <endpoint> [查询参数...]" >&2
  echo "端点: export-data | export-stats | compare | country" >&2
  exit 1
fi

ENDPOINT="$1"
shift

case "$ENDPOINT" in
  country)
    COUNTRY="${1:-}"
    [ -z "$COUNTRY" ] && { echo "❌ 缺少国家参数，如: $0 country 美国" >&2; exit 1; }
    URL="${BASE}/api/v1/openapi/country/$(python3 -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1]))" "$COUNTRY" 2>/dev/null || echo "$COUNTRY")"
    ;;
  export-data|export-stats|compare)
    QS=""
    for kv in "$@"; do
      QS="${QS}${QS:+&}${kv}"
    done
    URL="${BASE}/api/v1/openapi/${ENDPOINT}${QS:+?${QS}}"
    ;;
  *)
    echo "❌ 未知端点: $ENDPOINT" >&2
    exit 1
    ;;
esac

curl -sS "${URL}" -H "Authorization: Bearer ${API_KEY}"
