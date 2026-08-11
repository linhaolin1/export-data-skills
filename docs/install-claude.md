# Claude 安装指南

支持 **Claude Code** 与 **Claude Desktop**。安装后，AI 在需要出口数据时会自动调用；若你还未注册，Skill 会引导你先注册并获取 API Key。

## 方式一：自动安装（推荐）

```bash
bash <(curl -sL https://raw.githubusercontent.com/linhaolin1/export-data-skills/master/scripts/install-export-data-skill.sh)
```

脚本会：
1. 提示你注册与获取 API Key 的步骤（未注册时可打开浏览器完成）
2. 将 Skill 包复制到 `~/.claude/skills/export-data/`
3. 校验目录结构

## 方式二：手动安装

1. 将本仓库 `claude-skill/export-data/` 目录整体复制到 `~/.claude/skills/export-data/`

```bash
git clone https://github.com/linhaolin1/export-data-skills.git
cp -r export-trade-platform/claude-skill/export-data ~/.claude/skills/
```

2. 验证：

```bash
ls ~/.claude/skills/export-data/
# 应看到 SKILL.md 和 scripts/ 目录
```

3. 重启 Claude Code / Claude Desktop，向 AI 提问，例如：
   - "查一下 2025 年中国对美国的机电产品出口数据"
   - "对比 2024 和 2025 年中国出口总额"
   - "出口到美国需要注意什么"

## Skill 包内容

```
~/.claude/skills/export-data/
├── SKILL.md          # Skill 定义（含注册引导与调用说明）
└── scripts/
    └── query.sh      # 调用出口数据 API 的脚本
```

Skill 首次使用时引导流程：
1. 询问你是否已注册 → 未注册时给出注册链接
2. 要求提供 API Key（可引导在控制台创建）
3. 用 Key 调用 `/api/v1/openapi/*` 接口返回数据
4. 遇到 `402` 提示余额不足并给充值入口

## 注意事项

- 该 Skill 通过公开 REST 接口调用，无需本地安装 Go/Python
- 请勿将 API Key 提交到公共代码仓库
