---
name: explain-system
description: Explain any system using the complete 24-section template. Works in ANY project. Trigger with /explain [phase] [system_number]. Produces production-grade documentation covering goal, prerequisites, metrics, data flow, formula, thresholds, real example, worst-case scenarios, best-case scenarios, failure modes, exclusions, interactions, cost of delay, implementation scope, config & env vars, testing strategy, monitoring & health, permissions & access, rollback & migration, phase reasoning, scaling, project goals, and TL;DR.
---

# explain-system

## 🔴 CRITICAL RULE — Read the Template File First

BEFORE producing any explanation, you MUST read the template file using this priority:

1. **Project override:** `.opencode/SYSTEM_EXPLANATION_TEMPLATE.md` — if this file exists, use it
2. **Global default:** `~/.config/opencode/skills/explain-system/SYSTEM_EXPLANATION_TEMPLATE.md`

The file on disk is the SINGLE SOURCE OF TRUTH. This skill file is a summary/backup only. If this skill's template conflicts with the file on disk, THE FILE WINS. This rule exists because skills can become stale — the project file is always current.

Projects can customize their explanation template by placing `SYSTEM_EXPLANATION_TEMPLATE.md` inside their `.opencode/` directory. If no project override exists, the global generic template is used.

---

## How It Works

The user types `/explain [phase] [system_number]` — for example `/explain 2 12`.

You load this skill, then:
1. Check if `.opencode/SYSTEM_EXPLANATION_TEMPLATE.md` exists → if yes, read it
2. Otherwise, read `~/.config/opencode/skills/explain-system/SYSTEM_EXPLANATION_TEMPLATE.md`
3. Produce a complete **24-section explanation** using the template from the file

---

## The 24-Section Template (Summary — see file on disk for full detail)

You MUST produce ALL 24 sections below. Never skip any section. Each section must have real Business OS examples, real agent references, real data. No hypotheticals without grounding.

---

### Section 1: 🎯 MAIN GOAL — One Sentence
The single purpose of this system. A 15-year-old must understand it.

### Section 2: 🤷 THE PROBLEM IT SOLVES
Table: | Without This System | The Consequence | How System Fixes It |
Every row references a real agent or real scenario from Business OS.

### Section 3: 🧩 PREREQUISITES — What Must Exist First
Table: | Prerequisite (#) | Why Needed | Without It |
Checklist of systems that must be built and verified before this one.

### Section 4: 📊 CORE METRICS / COMPONENTS
For EACH metric/component:
- **Name + Emoji**
- **What It Measures** (15-year-old language)
- **How Scoring Works** (formula with real numbers, example calculation)
- **Business OS Real Example** (specific agent, specific action)
- **Why This Metric Exists** (the deeper failure mode it prevents)
- **Edge Cases Table** (minimum 4: zero-input, max-input, conflicting, malicious, outage)

### Section 5: 📐 DATA FLOW — ASCII Pipeline
```
[Source] ──data──> [This System: Input Processing]
                          │
                    [Core Logic]
                          │
                    ┌─────┴─────┐
                    ▼           ▼
              [Storage]   [Downstream]
```
Every arrow labeled. Every box has file/class name.

### Section 6: 📐 THE FORMULA
```
Total = (M1 × W1) + (M2 × W2) + ...
```
Table: | Metric | Weight | Why This Weight |
Table: | N/A Scenario | What Happens to Formula |

### Section 7: 🚦 THRESHOLDS — What Happens at Each Level
Table: | Score/State Range | Auto-Action | Business Impact | Founder Notification |
Recovery path shown with time estimates.
Irreversible states called out.

### Section 8: 🎯 REAL EXAMPLE — Full Trace Walkthrough
One specific agent over minimum 3 time periods. Show score changing (up, down, or staying). Real numbers, real actions.

### Section 9: 🔥 WORST-CASE SCENARIOS
Minimum 10 named scenarios across these categories:
1. 🎭 Gaming the system
2. 👻 Founder absence
3. 📉 Death spiral (multi-system failure)
4. 🤖 Perfect player (too good to be true)
5. 💥 One-strike catastrophe
6. 🎢 Oscillator (wild inconsistency)
7. 🚒 Flood (deliberate overload)
8. 🔌 Outage (dependency failure)
9. 🧟 Zombie (appears active, zero value)
10. ⚔️ Collision (conflicting decisions)

Each scenario: | Name | Description | Step-by-step trace | System Response | Why It Works |

### Section 10: 🏆 BEST-CASE SCENARIOS
Minimum 6 named scenarios:
1. 🌟 Consistent excellence
2. 🪁 Comeback from failure
3. 🛠️ Self-improver
4. 💡 Cost guardian
5. 📢 Honest reporter
6. 🏅 Perfect team

Each: | Name | Description | System Reward | Long-Term Effect |

### Section 11: 💥 SYSTEM FAILURE MODES — What If This System Breaks?
| Failure | Cause | Detection | Impact | Recovery |
Default state when down. Fallback/manual override. What data is lost.

### Section 12: 🚫 DELIBERATE EXCLUSIONS
| Feature Excluded | Why | When Added |
Top 5 questions someone would ask.

### Section 13: 🔗 SYSTEM INTERACTIONS — Inputs and Outputs
Inputs table: | Data | Source (#) | Format | Frequency | Latency |
Outputs table: | Data | Destination (#) | Format | Effect |

### Section 14: 📊 COST OF DELAY
| Category | Calculation | Monthly | Annual |
Wasted model costs, founder time, risk exposure. All with traceable formulas.

### Section 15: ⚙️ IMPLEMENTATION SCOPE
| Layer | Files | Complexity | Dependencies |
Estimated build time. Include frontend AND backend.

### Section 16: ⚙️ CONFIGURATION & ENV VARS
| Parameter | Default | Valid Range | Description |
Env vars table. Validation rule: every config value validated by Zod. No magic numbers.

### Section 17: 🧪 TESTING STRATEGY
Test files table. Test scenarios checklist (normal, zero, max, invalid, race, corrupt, malicious).
Coverage targets: core 100%, routes 90%, store 95%. Mocking strategy.

### Section 18: 📡 MONITORING & HEALTH
Health endpoint format. Failure conditions. Metrics to track. Alert destinations (critical/warning/info).
Logging requirements — structured JSON. If not logged, it didn't happen.

### Section 19: 🔐 PERMISSIONS & ACCESS
Permission matrix (Founder, Master Orch, Dept Head, Worker, Auditor).
Default-deny principle. Audit trail (append-only, tamper-evident). Isolation boundaries.

### Section 20: 🔄 ROLLBACK & DATA MIGRATION
First-run initialization scenarios. Rollback procedure (3 steps). Rollback window (30 min).
Backward compatibility table. Migration scripts.

### Section 21: 🔄 WHY THIS PHASE + THIS NUMBER
What previous systems built. Why THIS system fills THE GAP. What breaks without it.

### Section 22: 🏭 SCALING NOTES — 38 → 380 → 3,800 Agents
| Scale | What Changes | What Breaks | What Must Be Added |

### Section 23: 📈 WHY THIS MATTERS FOR THE $1B GOAL
| Requirement | How System Delivers | Measurable Impact |

### Section 24: 🎯 TL;DR — One Paragraph Summary
Maximum 5 sentences. Passes 15-year-old test.

---

## Final Verification

Before delivering, check:
- [ ] Read template from disk using the priority chain (project override > global default)
- [ ] All 24 sections present (none skipped)
- [ ] Every edge case has handling mechanism
- [ ] Real project agents and data referenced
- [ ] Failure mode documented
- [ ] No contradictions between sections
- [ ] TL;DR is 5 sentences or fewer
- [ ] Tables used for structured data

---

## Trigger Command

When user says `/explain [phase] [number]` — load this skill, then **read the template from disk** (priority: `.opencode/SYSTEM_EXPLANATION_TEMPLATE.md` > global fallback), then produce the 24-section explanation for the specified system.
