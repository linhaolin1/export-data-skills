# 常见问题（FAQ）

## 注册与 API Key

### 如何注册？
打开 https://export-data.cn/register，填写用户名/邮箱/密码即可。注册成功后自动登录。

### 如何创建 API Key？
登录后进入 https://export-data.cn/api-console → 「API Keys」→「创建 API Key」→ 输入名称点击创建。**Key 仅显示一次**，请立即保存（数据库仅存哈希，丢失无法找回，只能撤销重建）。

### Key 可以设置限额吗？
可以。创建或编辑 Key 时可设置每日/每月调用上限（0 = 不限），超限返回 `429 RATE_LIMITED`。

### Key 泄露了怎么办？
在 API 控制台删除（撤销）该 Key 即可立即失效，再创建新 Key。

## 计费

### 如何计费？
每个 Skill 按次计费，单价见 `GET /api/v1/skills` 的 `price_per_call`（分/次）。**只有成功返回才计费**，业务失败（如参数错误、数据不存在）不扣费。

### 如何充值？
API 控制台 → 账户余额 → 输入金额（单位：分）→「充值(模拟)」即时到账。微信/支付宝支付预留中，当前大额充值可联系管理员人工入账。

### 什么是额度包？
一次性购买 N 次调用 + 有效期（如 30 天）。调用时**优先扣额度包次数**，用完自动切换余额扣费。

### 余额不足会怎样？
返回 `402 INSUFFICIENT_BALANCE`，调用不执行、不计费。充值后即可恢复。

## 调用与错误排查

### 401 INVALID_API_KEY
Key 不存在/格式错误。检查是否以 `sk-` 开头、是否被删除、是否复制完整。

### 402 INSUFFICIENT_BALANCE
余额与额度包均不足。去控制台充值或购买额度包。

### 429 RATE_LIMITED
达到 Key 的日/月调用上限。可在控制台调高限额，或等待次日重置。

### 404 SKILL_NOT_FOUND
Skill 名称拼写错误。可用 `GET /api/v1/skills` 查看全部可用 Skill。

### 返回数据为空 / 404 country
- `query_export_data` 无数据：该年份/编码/国家组合无记录，可换年份或去掉筛选条件
- `get_country_info` 404：该国家信息尚未收录，可联系管理员补充

## 其他

### 支持哪些 Agent？
任何支持 OpenAI Function Calling / 工具调用的 Agent（Claude、ChatGPT、通义、自定义 Agent）均可接入，也支持纯 REST 调用。

### 数据来源与更新频率？
数据来自中国海关出口统计，按年度聚合（`export_data_yearly_agg`），覆盖全部 HS 编码与国家。

### 如何联系？
站内反馈（页面右下角「反馈」按钮）或管理员邮箱。
