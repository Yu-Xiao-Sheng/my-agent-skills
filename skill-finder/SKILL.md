---
name: skill-finder
description: Use when users want to find and install skills for Claude Code. This skill searches multiple skill marketplaces, presents a ranked list of matching skills with details (name, description, downloads, source link), and helps users install their chosen skills.
---

# Skill Finder

This skill helps users discover and install Claude Code skills from multiple marketplaces based on their requirements.

## When to Use This Skill

Use this skill when:
- User asks to find skills for a specific purpose (e.g., "find me a skill for PDF processing")
- User wants to search for skills by keyword or category
- User wants to browse available skills
- User wants to install a skill after reviewing options

Do NOT use this skill when:
- User wants to create a new skill (use skill-creator instead)
- User asks about using skills they already have installed

## Search Process

### Step 1: Understand User Requirements

Before searching, clarify what the user needs. Ask about:
- What task or problem should the skill solve?
- Any specific features or capabilities required?
- Preferred programming language or framework?

If the user's request is already clear from context, proceed directly to search.

### Step 2: Search All Marketplaces

Search marketplaces in priority order. Use these tools:

#### Primary Search Tools

1. **Web Search** - Use `mcp__web-search-prime__web_search_prime` with queries:
   ```
   claude skill {keyword} site:skillsmp.com
   claude skill {keyword} site:clawhub.ai
   ```

2. **GitHub Repository Search** - Use `mcp__zread__search_doc`:
   ```
   repo_name: "ComposioHQ/awesome-claude-skills"
   query: {keyword}
   ```

3. **GitHub Structure Browse** - Use `mcp__zread__get_repo_structure` to browse categories

4. **Web Fetch** - Use `mcp__web-reader__webReader` for detailed marketplace pages

#### Marketplace Priority

| Priority | Marketplace | Skills Count | Search Method |
|----------|-------------|--------------|---------------|
| 1 | SkillsMP | 700,000+ | Web search + direct fetch |
| 2 | ClawHub | 13,000+ | Web search + direct fetch |
| 3 | ComposioHQ/awesome-claude-skills | 200+ | mcp__zread tools |
| 4 | travisvn/awesome-claude-skills | varies | mcp__zread tools |
| 5 | SkillsLLM | varies | Web search |
| 6 | Tencent SkillHub | varies | Web search |

### Step 3: Collect Skill Information

For each found skill, extract:
- **Name**: Skill identifier (kebab-case)
- **Description**: Brief description of functionality
- **Downloads/Stars**: Popularity metric
- **Source URL**: Direct link to skill page or repository
- **Installation Method**: How to install

### Step 4: Rank and Present Results

Rank results by:
1. **Relevance** to user's query (primary)
2. **Popularity** (downloads/stars, descending)
3. **Source priority** (marketplace ranking)

Present at least 20 skills in a formatted table:

```markdown
## Found Skills for "{query}"

| # | Name | Description | Downloads | Source |
|---|------|-------------|-----------|--------|
| 1 | `skill-name` | Brief description | 1,234 | [SkillsMP](link) |
| 2 | `another-skill` | Another description | 567 | [GitHub](link) |
...

**Sorted by**: Relevance and download count
**Total found**: X skills from Y sources
```

### Step 5: Handle Insufficient Results

If fewer than 20 relevant skills found:
1. Broaden search terms (use related keywords)
2. Search related categories
3. Include "similar purpose" skills
4. Note to user: "Found X direct matches, added Y related skills"

### Step 6: Install Selected Skill

When user selects a skill (by number or name):

#### For SkillsMP/ClawHub Skills
```bash
# Download from provided URL
curl -L <download-url> -o /tmp/skill.zip
unzip /tmp/skill.zip -d ~/.claude/skills/
rm /tmp/skill.zip
```

#### For GitHub Repository Skills
```bash
# Option 1: Clone and copy
git clone --depth 1 <repo-url> /tmp/skill-repo
cp -r /tmp/skill-repo/<skill-folder> ~/.claude/skills/
rm -rf /tmp/skill-repo

# Option 2: Direct download using mcp__zread__read_file
# Read SKILL.md content and write to local
```

#### Verify Installation
```bash
ls -la ~/.claude/skills/<skill-name>/
cat ~/.claude/skills/<skill-name>/SKILL.md | head -10
```

## Output Format Examples

### Search Results Table

```markdown
## 🔍 Found 24 Skills for "PDF processing"

| # | Name | Description | Downloads | Source |
|---|------|-------------|-----------|--------|
| 1 | `pdf` | Extract text, tables, metadata, merge & annotate PDFs | 12.5k | [SkillsMP](https://skillsmp.com/skills/anthropics-pdf) |
| 2 | `docx` | Create, edit, analyze Word docs with tracked changes | 8.3k | [SkillsMP](https://skillsmp.com/skills/anthropics-docx) |
| 3 | `pdf-editor` | Rotate, merge, split, and compress PDF files | 5.1k | [ClawHub](https://clawhub.ai/skills/pdf-editor) |
| 4 | `document-skills` | Suite of document processing tools | 3.2k | [GitHub](https://github.com/ComposioHQ/awesome-claude-skills/tree/master/document-skills) |
...

**Sorted by**: Downloads (descending)
**Sources**: SkillsMP (15), ClawHub (6), GitHub (3)
```

### Skill Detail Card

When user asks for more details about a specific skill:

```markdown
## 📦 pdf-editor

**Description**: Rotate, merge, split, and compress PDF files with ease.

**Downloads**: 5,100+
**Author**: @skill-author
**Last Updated**: 2025-03-15
**Source**: [ClawHub](https://clawhub.ai/skills/pdf-editor)

**Features**:
- Rotate PDF pages
- Merge multiple PDFs
- Split PDF by pages
- Compress PDF file size

**Installation**:
\`\`\`bash
curl -L https://clawhub.ai/skills/pdf-editor/download -o skill.zip
unzip skill.zip -d ~/.claude/skills/
\`\`\`
```

## Common Search Queries

| User Request | Search Keywords |
|--------------|-----------------|
| PDF handling | pdf, document, merge, split |
| Image editing | image, photo, resize, crop |
| Code review | code-review, review, lint |
| Testing | test, testing, e2e, playwright |
| Git workflow | git, commit, branch, merge |
| API development | api, rest, graphql, openapi |
| Data analysis | data, csv, excel, analysis |
| Documentation | docs, documentation, markdown |
| Deployment | deploy, ci-cd, pipeline |

## Notes

- Always search multiple sources for comprehensive results
- If a marketplace is unavailable, continue with other sources
- For GitHub sources, check for recent commits as freshness indicator
- Consider skill complexity and dependencies when recommending
- After installation, remind user they may need to restart Claude Code

## Related Skills

- **skill-creator** - For creating new skills
- **using-superpowers** - For understanding how to use skills
