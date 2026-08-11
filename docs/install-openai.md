# OpenAI Function Calling / 自定义 Agent 接入

## 1. 获取工具 Schema

```bash
curl https://export-data.cn/api/v1/skills -H "Authorization: Bearer sk-你的APIKey"
```

返回即为 OpenAI Function Calling / Claude Tools 兼容的工具数组，可直接注入。每个工具附带 `endpoint`、`method` 与实时单价。

## 2. 工具回调

Agent 发起工具调用后，回调统一走 Function Calling 兼容端点：

```
POST https://export-data.cn/api/v1/skills/invoke
Authorization: Bearer sk-你的APIKey
Content-Type: application/json
```

请求体：
```json
{
  "name": "query_export_data",
  "arguments": {"year": 2025, "code": "85", "limit": 5}
}
```

返回体：
```json
{
  "success": true,
  "data": { "list": [...], "total": 123, "page": 1, "limit": 5, "totalPages": 25 }
}
```

## 3. 接入示例（JavaScript）

```js
// 1. 工具回调执行函数
async function executeTool(toolCall) {
  const res = await fetch('https://export-data.cn/api/v1/skills/invoke', {
    method: 'POST',
    headers: {
      'Authorization': 'Bearer sk-你的APIKey',
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      name: toolCall.name,
      arguments: JSON.parse(toolCall.arguments || '{}'),
    }),
  });
  return await res.json();
}
```

## 4. 注册引导

若用户尚未注册或 Key 无效（`401 INVALID_API_KEY`），请在回复中引导：
- 注册：https://export-data.cn/register
- 创建 Key：登录后进入 https://export-data.cn/api-console → 创建 API Key
- 余额不足（`402`）：控制台充值或购买额度包
