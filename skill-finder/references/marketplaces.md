# Skill Marketplaces Reference

This document contains detailed information about each skill marketplace.

## 1. SkillsMP (https://skillsmp.com)

**Priority**: Highest
**Estimated Skills**: 700,000+
**Format**: Standard SKILL.md format

### Search Methods
- Web Search: `site:skillsmp.com {keyword}`
- Direct URL: `https://skillsmp.com/skills?q={keyword}`

### Installation
SkillsMP provides direct download links for skills. Typical installation:
```bash
# Download skill zip
curl -L <download-url> -o skill.zip
unzip skill.zip -d ~/.claude/skills/
```

### Metadata Available
- Download count
- Author information
- Last updated date
- Skill category
- User ratings

---

## 2. ClawHub (https://clawhub.ai)

**Priority**: High
**Estimated Skills**: 13,000+
**Format**: Standard SKILL.md format with versioning

### Features
- npm-like versioning
- Vector search for skill discovery
- Bundle uploads

### Search Methods
- Web Search: `site:clawhub.ai/skills {keyword}`
- Direct URL: `https://clawhub.ai/skills?q={keyword}`

### Installation
```bash
# If CLI available
clawhub install <skill-name>

# Or manual download
curl -L <download-url> -o skill.zip
unzip skill.zip -d ~/.claude/skills/
```

---

## 3. ComposioHQ/awesome-claude-skills (GitHub)

**Priority**: Medium-High
**Estimated Skills**: 200+
**Format**: Standard SKILL.md format
**URL**: https://github.com/ComposioHQ/awesome-claude-skills

### Categories
- Document Processing
- Development & Code Tools
- Data & Analysis
- Business & Marketing
- Communication & Writing
- Creative & Media
- Productivity & Organization
- Collaboration & Project Management
- Security & Systems
- App Automation via Composio

### Installation
```bash
# Clone the repo
git clone https://github.com/ComposioHQ/awesome-claude-skills.git

# Copy specific skill
cp -r awesome-claude-skills/<skill-name> ~/.claude/skills/
```

### Search Using mcp__zread
```
mcp__zread__search_doc with repo_name="ComposioHQ/awesome-claude-skills" and query
```

---

## 4. travisvn/awesome-claude-skills (GitHub)

**Priority**: Medium
**Format**: Standard SKILL.md format
**URL**: https://github.com/travisvn/awesome-claude-skills

### Installation
```bash
git clone https://github.com/travisvn/awesome-claude-skills.git
cp -r awesome-claude-skills/<skill-name> ~/.claude/skills/
```

---

## 5. SkillsLLM (https://skillsllm.com)

**Priority**: Medium-Low
**Format**: Standard SKILL.md format

### Search Methods
- Web Search: `site:skillsllm.com {keyword}`
- Direct URL: `https://skillsllm.com/search?q={keyword}`

---

## 6. Tencent SkillHub (https://skillhub.tencent.com)

**Priority**: Low
**Language Focus**: Chinese skills
**Format**: Standard SKILL.md format

### Search Methods
- Web Search: `site:skillhub.tencent.com {keyword}`

---

## Additional Sources

### anthropics/skills (Official)
**URL**: https://github.com/anthropics/skills
**Description**: Official Anthropic skills repository with example skills

### alirezarezvani/claude-skills
**URL**: https://github.com/alirezarezvani/claude-skills
**Description**: 223 production-ready Claude Code skills for 11 AI coding tools

### mhattingpete/claude-skills-marketplace
**URL**: https://github.com/mhattingpete/claude-skills-marketplace
**Description**: Curated marketplace of Claude Code plugins

---

## Search Query Patterns

### For Web Search (mcp__web-search-prime__web_search_prime)
```
"claude skill" {keyword}
"claude code skill" {keyword}
site:skillsmp.com {keyword}
site:clawhub.ai {keyword}
```

### For GitHub Search (mcp__zread__search_doc)
```
repo: ComposioHQ/awesome-claude-skills
query: {keyword}
```

---

## Skill Quality Indicators

When ranking skills, consider:

1. **Download Count** - Higher is generally better
2. **Last Updated** - More recent updates indicate active maintenance
3. **Author Reputation** - Known authors/organizations
4. **Documentation Quality** - Clear SKILL.md with examples
5. **Dependencies** - Fewer dependencies is often better
6. **Category Fit** - How well it matches user needs

---

## Installation Verification

After installing any skill, verify:

```bash
# Check skill exists
ls -la ~/.claude/skills/<skill-name>/

# Verify SKILL.md exists
cat ~/.claude/skills/<skill-name>/SKILL.md | head -20

# Check for required metadata
grep -E "^name:|^description:" ~/.claude/skills/<skill-name>/SKILL.md
```
