---
name: export-data
description: 查询中国出口贸易数据。当用户需要查询出口数据（按HS编码/国家/年份）、出口统计、跨年对比、或了解某国出口市场指引时使用。首次使用会引导用户注册账号并获取 API Key。
---

# 出口数据查询 Skill

提供中国海关出口贸易数据查询能力：出口数据明细、统计、跨年对比、国家市场指引。

## 第一步：确认 API Key（首次使用必做）

调用 API 需要 `sk-` 开头的 API Key。按以下顺序引导用户：

1. 询问用户：**"您已注册破茧外贸出口数据平台并创建 API Key 了吗？"**
2. 若未注册：引导打开 **https://export-data.cn/register** 注册账号（或用站内登录），注册后自动登录
3. 引导进入 **https://export-data.cn/api-console** → 点击「创建 API Key」→ 保存显示的 `sk-` Key（仅显示一次）
4. 提醒：若返回 `402 INSUFFICIENT_BALANCE`，需在控制台充值（模拟支付即时到账）或购买额度包

API Key 由用户通过环境变量 `EXPORT_DATA_API_KEY` 提供，或直接给出后在本会话内使用，**不要写入任何文件或仓库**。

## 第二步：查询数据

所有请求需携带请求头 `Authorization: Bearer <API_KEY>`，使用 `curl` 调用。若 `curl` 不可用可改用 `wget` 或 Python 的 `requests`。

### 查询出口数据（按编码/国家/年份筛选）

```bash
curl "https://export-data.cn/api/v1/openapi/export-data?year=2025&limit=5" \
  -H "Authorization: Bearer $EXPORT_DATA_API_KEY"
```

可选参数：`code`（HS编码前缀，如 85）、`country`（中文名，如 美国）、`trade_type`（贸易方式）、`year`（默认2025）、`page`、`limit`（5/10/20/50）。

### 出口统计（2/4 位 HS 码聚合）

```bash
curl "https://export-data.cn/api/v1/openapi/export-stats?code_level=4&year=2025" \
  -H "Authorization: Bearer $EXPORT_DATA_API_KEY"
```

### 跨年对比

```bash
curl "https://export-data.cn/api/v1/openapi/compare?years=2024,2025" \
  -H "Authorization: Bearer $EXPORT_DATA_API_KEY"
```

### 国家市场指引

```bash
curl "https://export-data.cn/api/v1/openapi/country/美国" \
  -H "Authorization: Bearer $EXPORT_DATA_API_KEY"
```

## 第三步：结果处理

- 直接向用户展示 `data` 中的结构化结果；数值单位为人民币（元），月度数组为 1-12 月出口额
- 查询失败时向用户说明错误码含义：

| 错误码 | 含义 | 处理 |
|---|---|---|
| 401 INVALID_API_KEY | Key 无效 | 引导在 api-console 重新创建 |
| 402 INSUFFICIENT_BALANCE | 余额不足 | 引导充值 https://export-data.cn/api-console |
| 403 KEY_DISABLED | Key 被禁用 | 引导在控制台启用/重建 |
| 404 | Skill/国家不存在 | 确认参数；国家信息未收录可换国家 |
| 429 RATE_LIMITED | 超日/月限额 | 引导调整限额或明日再试 |

## 计费说明（告知用户）

- 按调用次数计费，单价见 `GET https://export-data.cn/api/v1/skills` 的 `price_per_call`（分/次）
- 仅成功返回计费；额度包次数优先，用完自动扣余额
