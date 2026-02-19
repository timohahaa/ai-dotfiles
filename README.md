# ai-dotfiles

Global agents and skills for Cursor / Claude Code / Codex CLI.

All three tools use the same markdown format, so `make install` copies files to `~/.cursor`, `~/.claude`, and `~/.codex`.

## Structure

```
agents/          # subagent definitions (markdown + YAML frontmatter)
skills/          # skill packages (folder with SKILL.md each)
```

## Install

```
make install
```

Copies (not symlinks) everything to the three target directories. Re-run after adding or editing files.

To remove installed files:

```
make uninstall
```

## Adding stuff

**Agent** -- drop a `.md` file into `agents/`. Format:

```yaml
---
name: my-agent
description: When to use this agent.
---

Prompt body here.
```

**Skill** -- create a folder in `skills/` with a `SKILL.md` inside. Format:

```yaml
---
name: my-skill
description: When to use this skill.
---

Instructions for the agent.
```

See [subagents docs](https://cursor.com/docs/context/subagents) and [skills docs](https://cursor.com/docs/context/skills) for details.
