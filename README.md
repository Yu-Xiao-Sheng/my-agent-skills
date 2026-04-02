# My Claude Skills

个人收集和自建的 Agent Skills 集合，兼容所有支持 [Agent Skills 标准](https://agentskills.io) 的 AI 工具。

## 兼容的工具

| 工具 | 状态 | Skills 目录 |
|------|------|-------------|
| Claude Code | ✅ 完全兼容 | `~/.claude/skills/` |
| OpenClaw | ✅ 完全兼容 | `~/.openclaw/skills/` |
| Cursor | ✅ 支持 | 项目级 `.cursor/skills/` |
| Windsurf | ✅ 支持 | 项目级 `.windsurf/skills/` |
| Codex CLI | ✅ 支持 | `~/.codex/skills/` |
| 其他 Agent Skills 兼容工具 | ✅ 支持 | 参考对应工具文档 |

## Skills 列表

| Skill | 描述 | 关键词 |
|-------|------|--------|
| [skill-finder](./skill-finder) | 搜索并安装 skills，支持多个市场places | skill, search, install, marketplace |

## 快速安装

### 一键安装脚本

```bash
# 安装所有 skills（自动检测工具）
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/my-claude-skills/main/install.sh | bash

# 安装单个 skill
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/my-claude-skills/main/install.sh | bash -s -- skill-finder

# 指定目标工具
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/my-claude-skills/main/install.sh | bash -s -- --tool claude

# 查看可用 skills
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/my-claude-skills/main/install.sh | bash -s -- --list
```

### 手动安装

#### Claude Code

```bash
# 克隆仓库
git clone https://github.com/YOUR_USERNAME/my-claude-skills.git

# 安装所有 skills
cp -r my-claude-skills/skill-*/ ~/.claude/skills/

# 安装单个 skill
cp -r my-claude-skills/skill-finder ~/.claude/skills/
```

#### OpenClaw

```bash
# 安装到 OpenClaw
cp -r my-claude-skills/skill-*/ ~/.openclaw/skills/
```

#### Cursor（项目级）

```bash
# 安装到当前项目
cp -r my-claude-skills/skill-*/ .cursor/skills/
```

#### Codex CLI

```bash
# 安装到 Codex
cp -r my-claude-skills/skill-*/ ~/.codex/skills/
```

### 通用安装方法

所有兼容 Agent Skills 标准的工具都遵循相同结构：

```
<tool-skills-directory>/
├── skill-name/
│   └── SKILL.md          # 必需：技能定义文件
```

**步骤**：
1. 确定你的工具的 skills 目录位置
2. 将 skill 文件夹复制到该目录
3. 重启工具或重新加载配置

## Skill 目录结构

每个 skill 遵循 Agent Skills 标准结构：

```
skill-name/
├── SKILL.md              # 必需：技能定义（包含 YAML frontmatter）
│   ├── name: skill-name
│   ├── description: ...
│   └── ... (技能指令)
├── references/           # 可选：参考文档
│   └── *.md
├── scripts/              # 可选：辅助脚本
│   └── *.py, *.sh
└── assets/               # 可选：资源文件
    └── templates, images, etc.
```

## Skill 格式说明

所有 skills 使用标准的 `SKILL.md` 格式：

```markdown
---
name: skill-name
description: 技能描述，用于触发匹配
---

# Skill Title

技能的详细指令...

## When to Use

触发条件...

## Instructions

具体步骤...
```

## 关于 Agent Skills 标准

Agent Skills 是一个开放标准，让技能可以在不同 AI 工具间共享：

- **官网**: https://agentskills.io
- **规范**: SKILL.md 格式，YAML frontmatter + Markdown
- **渐进式加载**: 只在需要时加载完整技能内容
- **工具无关**: 一次编写，多处使用

## 添加新 Skill

如果你想添加自己的 skill：

1. Fork 本仓库
2. 创建新文件夹：`your-skill-name/`
3. 添加 `SKILL.md` 文件（必须包含 name 和 description）
4. 可选添加 `references/`、`scripts/`、`assets/` 目录
5. 提交 Pull Request

## 相关资源

- [Agent Skills 官网](https://agentskills.io)
- [Claude Code 文档](https://docs.anthropic.com/claude-code)
- [SkillsMP - Skills 市场](https://skillsmp.com) - 700,000+ skills
- [ClawHub - Skills 市场](https://clawhub.ai) - 13,000+ skills
- [ComposioHQ/awesome-claude-skills](https://github.com/ComposioHQ/awesome-claude-skills)
- [Anthropic 官方 Skills](https://github.com/anthropics/skills)

## 许可证

MIT License
