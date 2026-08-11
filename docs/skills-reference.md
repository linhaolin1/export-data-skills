# Skill 详细参考

所有请求需携带：`Authorization: Bearer sk-你的APIKey`

## 1. query_export_data — 出口数据查询

查询中国出口贸易数据，返回按出口额降序的商品明细（含 12 个月度金额）。

```
POST https://export-data.cn/api/v1/skills/invoke
```

| 参数 | 类型 | 必填 | 说明 |
|---|---|---|---|
| code | string | 否 | HS 商品编码前缀，如 `85`、`8503` |
| country | string | 否 | 目的国名称（中文），如 `美国` |
| trade_type | string | 否 | 贸易方式，如 `一般贸易` |
| year | integer | 否 | 年份，默认 2025 |
| page | integer | 否 | 页码，默认 1 |
| limit | integer | 否 | 每页 5/10/20/50，默认 20 |

请求示例：
```json
{"name":"query_export_data","arguments":{"year":2025,"code":"85","limit":5}}
```

返回结构：
```json
{
  "success": true,
  "data": {
    "list": [
      {"code":"8503","name":"…", "country":"美国", "trade_type":"一般贸易",
       "total_value":123456, "total_quantity":100, "months":[0,0,...]}
    ],
    "total": 123, "page": 1, "limit": 5, "totalPages": 25
  }
}
```

REST 直连：`GET /api/v1/openapi/export-data?code=85&country=美国&year=2025&limit=5`

## 2. get_export_stats — 出口统计

按 2 位或 4 位 HS 编码聚合的国家-品类出口额排名。

| 参数 | 类型 | 必填 | 说明 |
|---|---|---|---|
| code_level | string | 否 | HS 编码级别：`2` 或 `4`，默认 4 |
| country | string | 否 | 目的国名称（中文） |
| year | integer | 否 | 年份 |

请求示例：
```json
{"name":"get_export_stats","arguments":{"code_level":"4","year":2025}}
```

REST 直连：`GET /api/v1/openapi/export-stats?code_level=4&year=2025`

## 3. compare_export_data — 跨年度对比

按年返回月度出口额、总出口额、国家数、产品数及末两期同比增长率。

| 参数 | 类型 | 必填 | 说明 |
|---|---|---|---|
| years | string | **是** | 逗号分隔年份，如 `2024,2025`，最多 5 个 |
| country | string | 否 | 目的国名称（中文） |
| hs_code | string | 否 | HS 商品编码前缀 |
| trade_type | string | 否 | 贸易方式 |

请求示例：
```json
{"name":"compare_export_data","arguments":{"years":"2024,2025"}}
```

REST 直连：`GET /api/v1/openapi/compare?years=2024,2025`

## 4. get_country_info — 国家市场指引

获取国家出口市场信息：市场概况、法律、文化、经济、物流、政治风险、优惠政策、商业惯例、营商环境。

| 参数 | 类型 | 必填 | 说明 |
|---|---|---|---|
| country | string | **是** | 国家中文名或代码，如 `美国` 或 `US` |

请求示例：
```json
{"name":"get_country_info","arguments":{"country":"美国"}}
```

REST 直连：`GET /api/v1/openapi/country/美国`（不存在返回 404）

## Skill 目录接口

```
GET https://export-data.cn/api/v1/skills
```

返回 4 个 Skill 的 **OpenAI Tool Schema**（`name/description/parameters`），并附带：
- `endpoint` / `method`：REST 直连地址
- `price_per_call`：实时单价（分/次，未配置为 0 即免费）

可直接将该响应注入 OpenAI Function Calling / Claude Tools。
