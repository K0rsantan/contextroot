![ContextRoot hero](docs/assets/contextroot-hero.png)

# ContextRoot

**ContextRoot helps Codex, Claude, OpenCode/OpenClaw, Hermes, and other agents understand how each folder works.**

ContextRoot is a local-first folder context system for agentic workflows. It gives AI coding agents a simple way to find a workspace's mission, memory, protocols, handoffs, backlog, and reusable skills without relying on one giant prompt or a fragile chat history.

This project is inspired by patterns shared across the AI coding-agent community. The goal here is not to claim the original idea of folder-level agent instructions, but to package the pattern into a practical, reusable starter system.

## At A Glance

| Area | What ContextRoot Provides |
| --- | --- |
| Root instructions | `AGENTS.md`, `CLAUDE.md`, or adapter files for common agents |
| Folder context | A local `.agent/` scaffold for each meaningful workspace |
| Memory | Durable lessons and preferences that should survive across sessions |
| Protocols | Repeatable workflows agents can follow before inventing new process |
| Handoffs | Notes for work that crosses folders, tools, or ownership boundaries |
| Backlog | Future improvements and cleanup ideas |
| Skills | Reusable local capabilities and commands |

## Quick Start

One-command clone or update:

```bash
bash -c 'set -e; repo="${HOME}/contextroot"; if [ -d "$repo/.git" ]; then git -C "$repo" pull; else git clone https://github.com/K0rsantan/contextroot.git "$repo"; fi; bash "$repo/scripts/install.sh" --agent codex --target . --merge --backup'
```

Clone the repo, then run the installer against a workspace:

```bash
git clone https://github.com/K0rsantan/contextroot.git
cd contextroot
bash scripts/install.sh --agent codex --target /path/to/workspace --merge --backup
```

For the current folder:

```bash
bash scripts/install.sh --agent claude --target . --merge --backup
```

Preview changes first:

```bash
bash scripts/install.sh --agent opencode --target . --dry-run
```

## Supported Agents

| Agent | Root File |
| --- | --- |
| Codex | `AGENTS.md` |
| OpenCode / OpenClaw | `AGENTS.md` |
| Claude | `CLAUDE.md` |
| Hermes | `AGENTS.md` plus `HERMES.md` adapter |
| Generic agents | `AGENTS.md` |

ContextRoot keeps the folder scaffold universal:

```txt
.agent/
  memory.md
  protocols.md
  handoffs.md
  backlog.md
  skills.md
```

Agent-specific files point agents toward the same local context layer.

## Folder Structure

```txt
workspace/
  AGENTS.md or CLAUDE.md
  .agent/
    memory.md
    protocols.md
    handoffs.md
    backlog.md
    skills.md
  product/
    AGENTS.md
    .agent/
      memory.md
      protocols.md
      handoffs.md
      backlog.md
      skills.md
```

The root file gives broad guidance. Deeper folders can add their own local mission, rules, and workflow memory.

## Why Use It

ContextRoot is useful when agents are expected to do real work across projects, not just answer one-off questions.

- Agents can route tasks to the right folder.
- Folder-specific memory stays close to the work.
- Repeated workflows become protocols instead of repeated prompts.
- Handoffs between tools and domains become visible.
- Public templates can stay separate from private operating folders.
- Agentic workflows become easier to review, repair, and improve.

## Workflow Map

```mermaid
flowchart TD
  A["User request"] --> B["Read root agent file"]
  B --> C["Find deepest relevant folder"]
  C --> D["Read local folder instructions"]
  D --> E["Use .agent memory and protocols"]
  E --> F["Do the work"]
  F --> G["Validate result"]
  G --> H["Update local memory or backlog when useful"]
```

## Installer Options

```bash
bash scripts/install.sh --help
```

Common options:

| Option | Purpose |
| --- | --- |
| `--agent` | Choose `codex`, `opencode`, `openclaw`, `claude`, `hermes`, or `generic` |
| `--target` | Choose the workspace to update |
| `--folder` | Create or repair a nested folder context |
| `--merge` | Append ContextRoot guidance to existing root files |
| `--backup` | Copy existing files before changing them |
| `--dry-run` | Preview planned changes without writing files |

## Safety Notes

ContextRoot changes files that AI agents may read as workspace instructions. Review the diff before committing.

Do not store secrets, credentials, private customer data, or sensitive personal details in `.agent/` files. See [Security And Privacy](docs/security-and-privacy.md).

## Documentation

- [Agentic Workflows](docs/agentic-workflows.md)
- [Security And Privacy](docs/security-and-privacy.md)

## License

MIT
