# 出口数据 Skill — AI Agent 接入文档

将**中国出口贸易数据**接入你的 AI 助手（Claude / ChatGPT / 任意 Agent），按调用次数计费。

- 服务域名：`https://export-data.cn`
- API 文档：本目录
- 4 个 Skill：出口数据查询、出口统计、跨年对比、国家市场指引

---

## 快速开始（3 步）

### 第 1 步：注册并获取 API Key

1. 打开 **https://export-data.cn/register** 注册账号
2. 登录后进入 **https://export-data.cn/api-console**
3. 点击「创建 API Key」，**保存仅显示一次的 `sk-` 密钥**（数据库只存哈希，丢失无法找回）
4. 建议先充值（控制台「充值(模拟)」即时入账）或购买额度包，否则调用会返回 `402 INSUFFICIENT_BALANCE`

### 第 2 步：安装到 AI 助手

| 平台 | 方式 |
|---|---|
| **Claude Code / Claude Desktop** | 运行安装脚本，或手动复制 `claude-skill/export-data/` 到 `~/.claude/skills/`，详见 [install-claude.md](install-claude.md) |
| **OpenAI / 自定义 Agent** | 获取工具 Schema 注入 Agent，详见 [install-openai.md](install-openai.md) |
| **REST / curl / Python** | 直接调用，详见 [api-examples.md](api-examples.md) |

### 第 3 步：开始使用

```
GET https://export-data.cn/api/v1/skills        # 查看全部 Skill + 实时单价
POST https://export-data.cn/api/v1/skills/invoke  # Function Calling 兼容调用
```

---

## Skill 一览

| Skill | 说明 | 主要参数 |
|---|---|---|
| `query_export_data` | 出口数据查询（商品/国家/贸易方式/月度明细） | code, country, trade_type, year, page, limit |
| `get_export_stats` | 出口统计（2/4 位 HS 码聚合排名） | code_level, country, year |
| `compare_export_data` | 跨年度对比（月度/总量/同比） | years, country, hs_code, trade_type |
| `get_country_info` | 国家市场指引（法律/文化/经济/物流/风险/政策） | country |

详细参数见 [skills-reference.md](skills-reference.md)。

## 计费

### Skill 单价（分/次，实时价格以 `GET /api/v1/skills` 为准）

| Skill | 单价 | 说明 |
|---|---|---|
| `get_country_info` | 免费 | 国家市场指引（引流） |
| `get_export_stats` | ¥0.10 | 出口统计 |
| `query_export_data` | ¥0.20 | 出口数据查询（核心） |
| `compare_export_data` | ¥0.30 | 跨年度对比 |

### 额度包

| 包 | 次数 | 价格 | 有效期 |
|---|---|---|---|
| 体验包 | 100 次 | ¥9.9 | 30 天 |
| 入门包 | 1,000 次 | ¥69 | 90 天 |
| 专业包 | 10,000 次 | ¥499 | 365 天 |
| 企业包 | 100,000 次 | ¥3,999 | 365 天 |

- **按次计费**：成功返回才计费，业务失败不扣费
- **扣费顺序**：额度包配额（未过期）→ 预付费余额
- **错误码**：`401 INVALID_API_KEY` · `402 INSUFFICIENT_BALANCE` · `403 KEY_DISABLED` · `404 SKILL_NOT_FOUND` · `429 RATE_LIMITED`

## 文档目录

- [skills-reference.md](skills-reference.md) — 4 个 Skill 的完整参数与返回结构
- [install-claude.md](install-claude.md) — Claude 安装指南（含自动安装脚本）
- [install-openai.md](install-openai.md) — OpenAI Function Calling / 自定义 Agent 接入
- [api-examples.md](api-examples.md) — curl / Python / JS 调用示例
- [FAQ.md](FAQ.md) — 常见问题（注册、Key、计费、错误排查）
