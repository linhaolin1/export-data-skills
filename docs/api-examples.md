# 调用示例

> 所有示例将 `sk-你的APIKey` 替换为你创建的真实 Key（创建方式见 README 快速开始）。

## curl

```bash
# 1. Skill 目录
curl https://export-data.cn/api/v1/skills \
  -H "Authorization: Bearer sk-你的APIKey"

# 2. 调用 Skill（Function Calling 兼容）
curl -X POST https://export-data.cn/api/v1/skills/invoke \
  -H "Authorization: Bearer sk-你的APIKey" \
  -H "Content-Type: application/json" \
  -d '{"name":"query_export_data","arguments":{"year":2025,"code":"85","limit":5}}'

# 3. REST 直连
curl "https://export-data.cn/api/v1/openapi/export-data?year=2025&code=85&limit=5" \
  -H "Authorization: Bearer sk-你的APIKey"

curl "https://export-data.cn/api/v1/openapi/export-stats?code_level=4&year=2025" \
  -H "Authorization: Bearer sk-你的APIKey"

curl "https://export-data.cn/api/v1/openapi/compare?years=2024,2025" \
  -H "Authorization: Bearer sk-你的APIKey"

curl "https://export-data.cn/api/v1/openapi/country/美国" \
  -H "Authorization: Bearer sk-你的APIKey"
```

## Python

```python
import requests

API_KEY = "sk-你的APIKey"
BASE = "https://export-data.cn/api/v1"


def invoke(name: str, arguments: dict) -> dict:
    r = requests.post(
        f"{BASE}/skills/invoke",
        headers={"Authorization": f"Bearer {API_KEY}"},
        json={"name": name, "arguments": arguments},
    )
    return r.json()


if __name__ == "__main__":
    print(invoke("query_export_data", {"year": 2025, "code": "85", "limit": 5}))
    print(invoke("get_export_stats", {"code_level": "4", "year": 2025}))
    print(invoke("compare_export_data", {"years": "2024,2025"}))
    print(invoke("get_country_info", {"country": "美国"}))
```

## Node.js

```js
const API_KEY = 'sk-你的APIKey';

async function invoke(name, arguments) {
  const res = await fetch('https://export-data.cn/api/v1/skills/invoke', {
    method: 'POST',
    headers: {
      'Authorization': `Bearer ${API_KEY}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({ name, arguments }),
  });
  return res.json();
}

invoke('query_export_data', { year: 2025, code: '85', limit: 5 }).then(console.log);
```

## 常见响应

成功：
```json
{"success":true,"data":{...}}
```

失败（余额不足）：
```json
{"success":false,"code":"INSUFFICIENT_BALANCE","message":"余额不足，请充值"}
```
HTTP 状态码：`401` 无效 Key · `402` 余额不足 · `403` Key 已禁用 · `404` Skill 不存在 · `429` 超日/月限额
