# Project Memory Init — Global Skill

> **Purpose:** Auto-create the complete memory infrastructure for ANY new project.
> When an AI agent opens a project for the first time, this skill ensures ALL memory files exist with proper templates.
> Any AI agent reads `memory/` folder and understands the entire project — zero explanation needed.

---

## Trigger

**Auto-detect:** When opening a project and NO `memory/` folder exists at root.

**Manual:** Boss says "Init memory" or "Setup project memory"

---

## Workflow

1. Analyze project (read package.json, folder structure, existing code)
2. Create `memory/` folder at project root
3. Create all 8 files with filled-in templates
4. Present summary to Boss
5. Append to `memory/loop-run-log.md`

---

## Files to Create (8 files)

```
project-root/
├── memory/
│   ├── PROJECT_MEMORY.md       # Project identity, tech stack, architecture
│   ├── MISSING_FEATURES_TODO.md # Build order, feature roadmap
│   ├── BUILD_STATUS.md          # Progress tracker, phase completion
│   ├── SESSION_CONTEXT.md       # Last session state, continuity
│   ├── AGENTS.md                # AI agent rules, safety, loop engineering
│   ├── LOOP.md                  # Master loop configuration
│   ├── loop-run-log.md          # Append-only run history
│   └── skills/
│       └── loop-triage/
│           └── SKILL.md         # Daily triage procedure
```

---

## Template: `memory/PROJECT_MEMORY.md`

```markdown
# PROJECT MEMORY — [Project Name]

> **Purpose:** Absolute single source of truth. Any AI agent reads this file once and understands the entire project from scratch.

---

## 1. PROJECT IDENTITY

**Name:** [Project Name]
**Repository Folder:** [folder name]
**Physical Location:** [full path]
**Owner:** [who runs this project]

### What This Project IS

[1-3 sentences describing what this project does]

### What This Project IS NOT

- [not this]
- [not that]

---

## 2. TECH STACK

| Layer | Technology | Version | Notes |
|-------|-----------|---------|-------|
| Frontend | [framework] | [version] | |
| Backend | [framework] | [version] | |
| Database | [DB/ORM] | [version] | |
| Runtime | [Node/Bun/Python] | [version] | |
| Package Manager | [npm/pnpm/bun] | — | |
| Validation | [Zod/etc] | — | |
| Styling | [CSS lib] | — | |

---

## 3. FOLDER STRUCTURE

```
[auto-detected from reading project]
```

---

## 4. ARCHITECTURE

[Data flow, key patterns, key decisions]

---

## 5. BUILD PROGRESS

| Phase | Status | Systems Built | Total |
|-------|--------|--------------|-------|
| Phase 1 | ⬜ | 0 | [N] |

---

## 6. RULES & CONSTRAINTS

- [critical rule 1]
- [critical rule 2]

---

## 7. KNOWN ISSUES

- [pre-existing bugs, workarounds]

---

## 8. CURRENT STATE

- **Branch:** main
- **Last action:** [what happened]
- **Next action:** [what to do next]

---

## 9. QUICK REFERENCE

| Command | Description |
|---------|-------------|
| `[command]` | [what it does] |
```

---

## Template: `memory/MISSING_FEATURES_TODO.md`

```markdown
# MISSING FEATURES — [Project Name] Build Order

> One at a time. No skipping. Each approved before next.

---

## PHASE 1 — [Phase Name]

- [ ] **#1 — [System Name]**
  [Description: what it does, why it matters]

- [ ] **#2 — [System Name]**
  [Description]

---

## PHASE 2 — [Phase Name]

- [ ] **#N — [System Name]**
  [Description]
```

---

## Template: `memory/BUILD_STATUS.md`

```markdown
# BUILD STATUS — [Project Name]

> Auto-updated after every session. Reflects the current MISSING_FEATURES_TODO.md.

---

## PHASE 1 — [Phase Name] (0/N completed)

| # | System | Status | Key Files |
|---|--------|--------|-----------|
| 1 | [System Name] | ⬜ | — |
| 2 | [System Name] | ⬜ | — |

---

## Total Progress: 0 / N systems (0%)
```

---

## Template: `memory/SESSION_CONTEXT.md`

```markdown
# SESSION CONTEXT — Last Session State

> Updated at end of each session. Auto-loaded for continuity.

---

## SESSION: [YYYY-MM-DD] — [Session Title]

### What Happened

[Summary of what was done]

---

### Files Created

| File | Lines | Description |
|------|-------|-------------|

### Files Modified

| File | Change | Description |
|------|--------|-------------|

### Current State

- **Systems shipped:** 0 / N

### Git State

- **Branch:** main
- **Uncommitted:** [N] files

### Next Steps

- [Next action]

---
## Session Audit

- **Session score:** [1-10]
- **Systems touched:** [list]
- **Systems completed:** [list]
- **Token estimate:** [est]
- **Escalations:** 0
- **Blockers:** None
```

---

## Template: `memory/AGENTS.md`

```markdown
# AGENTS.md — AI Agent Rules for [Project Name]

> Read this file at the START of every session. These rules override all defaults.

---

## 🔴 CRITICAL SAFETY RULES

### No Installs Without Approval
- NEVER run `npm install`, `bun add`, `pip install`, or any install command without **explicit verbal approval**.
- Always ask: "Boss, I need to install X. Approve?"

### Attempt Caps
- NEVER retry any task more than **3 times**.
- On 3rd failure: STOP. Append to loop-run-log.md. Escalate.

### Path Denylist — Never Auto-Edit Without Approval
The following paths are **OFF-LIMITS** without explicit approval:
- `.env`, `.env.*`
- `**/secrets/**`, `**/credentials/**`
- `**/*_key*`, `**/*_secret*`
- `auth/**`, `payments/**`, `billing/**`
- `**/migrations/**` (unless migration task)
- `k8s/production/**`, `**/.terraform/**`

**Override:** Must say exactly: `"APPROVED override for <filepath>"`

### Run Log Discipline
- Every session appends to `memory/loop-run-log.md`.
- Format: `| YYYY-MM-DD | Duration | Pattern | Items | Actions | Level | Outcome |`

---

## 📋 COMMUNICATION RULES

- Always address owner as **Boss**.
- Be concise. No preamble. No summaries.
- Use emojis for status (✅ ⬜ 🟡 🔴).

---

## 🏗️ BUILD DISCIPLINE

1. Read ALL memory files before any work.
2. Analyze existing code before writing new code.
3. Build one system at a time. No skipping phases.
4. Update BUILD_STATUS.md after each system completion.
5. Update SESSION_CONTEXT.md at end of every session.
6. Append to loop-run-log.md at end of every session.

---

## 🧪 CODE STANDARDS

- TypeScript strict mode, no `any`, Zod on all inputs.
- Named exports over default exports.
- No comments in production code.
- Prefer `const` over `let`. Never `var`.

---

## 🔄 LOOP ENGINEERING

See `memory/LOOP.md` for active loops and configuration.
```

---

## Template: `memory/LOOP.md`

```markdown
# LOOP.md — Loop Configuration for [Project Name]

> Master configuration for ALL active loops.
> Every loop must be registered here before running.

---

## 🟢 Active Loops

### 1. Daily Triage (L1 — Report Only)

| Field | Value |
|-------|-------|
| **Status** | ✅ Active |
| **Cadence** | On-demand via Boss command |
| **Pattern** | Report only — no auto-fix |
| **Skill** | `memory/skills/loop-triage/SKILL.md` |
| **State** | `MISSING_FEATURES_TODO.md`, `BUILD_STATUS.md` |
| **Run log** | `memory/loop-run-log.md` |

### Command
```
Boss says: "Run daily triage"
Agent: Read all state files → Classify → Report → Log
```

---

## 🔴 Safety Rules (ALL LOOPS)

- **Attempt Caps:** Max 3 attempts. On 3rd failure → STOP → escalate.
- **Path Denylist:** Never auto-edit .env, secrets/, auth/, payments/, billing/
- **Kill Switch:** "Kill all loops" stops everything.
- **Run Log:** Every run appends to loop-run-log.md.

---

## 🟡 Planned Loops

[List future loops here]
```

---

## Template: `memory/loop-run-log.md`

```markdown
# Loop Run Log — [Project Name]

> One-line-per-session log. Appended at end of every session. Never deleted.

| Date | Duration | Pattern | Items Found | Actions Taken | Level | Outcome |
|------|----------|---------|-------------|---------------|-------|---------|
| [YYYY-MM-DD] | [time] | init | 0 | Project memory initialized | L0 | ✅ |
```

---

## Template: `memory/skills/loop-triage/SKILL.md`

```markdown
# Loop Triage Skill — Daily Status Check

## Purpose
Run a daily triage on MISSING_FEATURES_TODO.md and BUILD_STATUS.md.
Report only — never auto-fix.

## When Boss Says
- "Run daily triage"
- "What's the status?"
- "What should we build next?"

## Procedure

### Step 1 — Read State (in order)
1. `memory/MISSING_FEATURES_TODO.md`
2. `memory/BUILD_STATUS.md`
3. `memory/SESSION_CONTEXT.md`
4. `memory/loop-run-log.md`

### Step 2 — Analyze
Classify every pending system:

| Status | Meaning |
|--------|---------|
| 🔵 Ready | All prerequisites done, no blockers |
| 🟡 Blocked | Needs a previous system first |
| 🟢 Shipped | Already built |
| ⚪ Parked | Not in current phase |

### Step 3 — Report
```
📋 DAILY TRIAGE — [YYYY-MM-DD]
─────────────────────────────
🔵 Ready to build: [system names]
🟡 Blocked: [system names + why]
🟢 Shipped this week: [system names]
⚪ Parked: [system names]

➡️ Suggested next: Build [system name]
```

### Step 4 — Log
Append to memory/loop-run-log.md:
```
| YYYY-MM-DD | 5m | daily-triage | N findings | 0 fixes | L1-report | ✅ |
```

## Safety Rules
- NEVER edit code. Report only.
- NEVER skip reading all state files.
- If no changes since last run, exit in <5 seconds.
```

---

## Detection Logic

When opening a project:

```
IF memory/ folder EXISTS:
  → Read all files → Project is fully understood
  → Continue normal work

IF memory/ folder DOES NOT EXIST:
  → This is a NEW project
  → Run this skill (create memory/ with all templates)
  → Analyze project to fill templates
  → Present to Boss for review
  → Proceed
```

---

## After Creation

1. Present this summary to Boss:
```
✅ MEMORY INITIALIZED — [Project Name]

📁 memory/ created with 8 files:
  ├── PROJECT_MEMORY.md        — Project identity
  ├── MISSING_FEATURES_TODO.md — Build order
  ├── BUILD_STATUS.md          — Progress tracker
  ├── SESSION_CONTEXT.md       — Session state
  ├── AGENTS.md                — AI agent rules
  ├── LOOP.md                  — Loop config
  ├── loop-run-log.md          — Run history
  └── skills/loop-triage/
      └── SKILL.md             — Daily triage procedure

Any AI agent reading memory/ knows everything.
```

2. Ask: "Does this look correct, Boss?"

3. After approval, the project is fully initialized. Every future session reads `memory/` and everything is clear.

---

## Compatibility

This skill works with ANY AI coding agent:
- OpenCode
- Claude Code
- Codex CLI
- Cursor
- Windsurf
- GitHub Copilot
- Any agent that reads SKILL.md files

The `memory/` folder is self-contained. Any agent opens it and understands the entire project in one read.
