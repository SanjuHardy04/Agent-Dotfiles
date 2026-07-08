# Agent-Dotfiles 🚀

**One repo. One command. Your entire AI agent setup restored.**

Stop losing your AGENTS.md, skills, and configs when your laptop dies. This repo is the backup you'll thank yourself for.

## The Problem 💥

Your AI coding agent (OpenCode, Claude Code, Cursor) has:
- Custom **AGENTS.md** rules (months of prompt engineering)
- **Skills** (dozens of specialized tools)
- **Config files** (MCP setup, API key references)

All **local**. All **gone** if your system corrupts.

Code is on GitHub. Agent config isn't. Until now.

## The Solution 🛡️

```
Fresh OS install
       │
       ▼
  One command
       │
       ▼
  AGENTS.md, skills, configs → restored to correct locations
       │
       ▼
  AI agent works exactly like before
```

## Quick Install ⚡

### Linux / macOS / WSL
```bash
curl -fsSL https://raw.githubusercontent.com/BlackBlazeXXX/Agent-Dotfiles/main/install.sh | bash
```

### Windows (PowerShell)
```powershell
iwr -useb https://raw.githubusercontent.com/BlackBlazeXXX/Agent-Dotfiles/main/install.ps1 | iex
```

## What Gets Installed 📦

| Component | Source → Target |
|-----------|----------------|
| `opencode/AGENTS.md` | `→ ~/.config/opencode/AGENTS.md` (4468 lines) |
| `opencode/opencode.json` | `→ ~/.config/opencode/opencode.json` |
| `opencode/opencode.jsonc` | `→ ~/.config/opencode/opencode.jsonc` |
| `opencode/skills/` | `→ ~/.config/opencode/skills/` (5 skill packages) |
| `opencode/env.template` | `→ ~/.config/opencode/.env` (fill in your key) |

### Skills Included

- **explain-system** — 24-section system documentation generator
- **gstack** (525MB) — Headless browser QA, code review, design review, ship workflow, investigate, spec, and 50+ sub-skills
- **marketing-intelligence** — Marketing, sales, copy, and research intelligence
- **project-memory-init** — Auto-creates `memory/` folder for every project
- **ui-ux-pro-max** — Design intelligence with 67 styles, 96 color palettes, 57 font pairings

## Setup After Install 🔧

```bash
# 1. Edit your .env file with your API key
nano ~/.config/opencode/.env

# 2. Start coding
opencode session
```

## Security 🔒

- **No API keys in this repo.** The `opencode.json` uses `${OPENCODE_API_KEY}` env var reference.
- `.env` files are in `.gitignore` — never accidentally committed.
- Copy `opencode/env.template` to `~/.config/opencode/.env` after install.

## Works With 🧩

| Tool | Status |
|------|--------|
| OpenCode CLI | ✅ Full support |
| Claude Code | 🔜 Coming |
| Cursor | 🔜 Coming |

## Project Structure

```
agent-dotfiles/
├── install.sh                 # Linux/Mac/WSL installer
├── install.ps1                # Windows PowerShell installer
├── .gitignore
├── README.md
│
├── opencode/                  # ★ OpenCode config (production-ready)
│   ├── AGENTS.md              # 4468-line master prompt
│   ├── opencode.json          # Config with env var references
│   ├── opencode.jsonc         # Fallback config
│   ├── env.template           # API key template (fill after install)
│   └── skills/                # 5 skill packages
│       ├── explain-system/
│       ├── gstack/            # 525MB, 50+ sub-skills
│       ├── marketing-intelligence/
│       ├── project-memory-init/
│       └── ui-ux-pro-max/
│
├── claude-code/               # 🔜 Coming
└── cursor/                    # 🔜 Coming
```

## Why This Exists

> "My laptop corrupted. All data gone. But projects were on GitHub. And each project had a `memory/` file. The AI didn't need re-explaining. But the AGENTS.md, skills, configs — all gone. Never again."
>
> — BlackBlazeXXX

---

**Built with JARVIS. Deployed with paranoia.**
# Agent-Dotfiles
