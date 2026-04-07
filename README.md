# 🤖 Pi Agent Setup

> Auto-spawning agent system for [pi coding agent](https://github.com/badlogic/pi-mono) — powered by Claude with **200k context**, intelligent subagent routing, and zero manual model selection.

## What This Does

Every task you give pi is automatically routed to the right subagent:

| You say | Pi spawns |
|---------|-----------|
| `"implement X feature"` | `scout → coder` chain |
| `"refactor the auth module"` | `scout → coder → reviewer` chain |
| `"find where X is defined"` | `scout` single |
| `"review this code"` | `reviewer` single |
| `"any security issues?"` | `analyst` single |
| `"add tests AND update docs"` | `coder` + `coder` parallel |

Each subagent runs in its **own isolated 200k context window** — no pollution between tasks.

---

## Agents

| Agent | Model | Context | Purpose |
|-------|-------|---------|---------|
| `scout` | claude-haiku-4-5 | 200k | Fast recon — maps files, finds code, traces dependencies |
| `coder` | auto by complexity | 200k | Writes, edits, creates files |
| `analyst` | auto by complexity | 200k | Security, architecture, performance deep-dives |
| `reviewer` | auto by complexity | 200k | Code review — bugs, security, style |

**Complexity routing:**
- Simple task → `haiku` (fast & cheap)
- Medium task → `sonnet` (balanced)
- Complex task → `opus` (most powerful)

---

## Setup

### Requirements
- macOS
- Node.js 18+ ([download](https://nodejs.org))
- Claude Pro or Max subscription ([claude.ai](https://claude.ai))

### Install

**Option A — Clone and run installer (recommended)**
```bash
git clone https://github.com/mhmj/pi-agent-setup.git
cd pi-agent-setup
chmod +x install.sh && ./install.sh
```

**Option B — Manual copy**
```bash
git clone https://github.com/mhmj/pi-agent-setup.git
cd pi-agent-setup

mkdir -p ~/.pi/agent/agents
cp .pi/agent/settings.json ~/.pi/agent/settings.json
cp .pi/agent/AGENTS.md ~/.pi/agent/AGENTS.md
cp .pi/agent/agents/*.md ~/.pi/agent/agents/
```

---

### First Time Login (no API key needed)

Pi works with your Claude subscription — no API key required.

```bash
# Start pi
pi

# Inside pi, type:
/login
```

Select **Claude Pro/Max** → browser opens → log in with your Claude account → done.

Your token is saved automatically to `~/.pi/agent/auth.json` and auto-refreshes.

---

### Update to Latest Config

```bash
cd pi-agent-setup
git pull
chmod +x install.sh && ./install.sh
```

---

## Context Settings

```json
{
  "defaultModel": "claude-sonnet-4-5",
  "compaction": {
    "enabled": true,
    "reserveTokens": 16384,
    "keepRecentTokens": 50000
  }
}
```

- **200k context** per agent and per subagent
- **Auto-compaction** kicks in before hitting the limit — summarizes old context so long sessions never break
- `reserveTokens` — always kept free for Claude's response
- `keepRecentTokens` — last 50k tokens never summarized (stays sharp on recent work)

---

## File Structure

```
~/.pi/agent/
├── settings.json       ← model + compaction config
├── AGENTS.md           ← orchestrator rules (auto subagent routing)
└── agents/
    ├── scout.md        ← fast recon agent
    ├── coder.md        ← code writer agent
    ├── analyst.md      ← deep analysis agent
    └── reviewer.md     ← code review agent
```

---

## Useful Pi Commands

| Command | What it does |
|---------|-------------|
| `/login` | Login with Claude subscription |
| `/logout` | Clear saved credentials |
| `/model` | Switch model on the fly |
| `/tree` | View conversation branches |
| `/settings` | Edit settings interactively |

---

## Troubleshooting

**Shows 1M context instead of 200k**
→ Wrong model. Check `~/.pi/agent/settings.json` — must be `claude-sonnet-4-5` not `claude-sonnet-4-6`

**`pi` command not found**
```bash
npm install -g @mariozechner/pi-coding-agent
```

**Login browser doesn't open**
```bash
# Try opening manually
pi --no-browser
# Then paste the URL shown into your browser
```

**Subagents not spawning**
→ Check `~/.pi/agent/AGENTS.md` exists and `~/.pi/agent/agents/` folder has all 4 `.md` files
