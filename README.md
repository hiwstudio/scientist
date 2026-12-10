# Scientist

A standalone, agent-agnostic **research laboratory**. Point any agent at this folder — Claude
Code, Codex, or a HERMES agent — and it will run deep, evidence-driven research instead of giving
you the first plausible answer that comes to its head.

The intelligence lives in the **files**, not in any one agent. The folder is the constant; the
agent is swappable. If Claude Code isn't available, use Codex. If Codex isn't available, use a
HERMES agent. They all read the same `SCIENTIST.md` and behave the same way.

## What's inside

```
scientist/
├── README.md            <- you are here
├── SCIENTIST.md         <- THE BRAIN. The rules every agent must follow in this folder.
├── CLAUDE.md / AGENTS.md <- auto-activation: agents that read these engage SCIENTIST.md on their own
├── START-HERE.md        <- copy-paste kickoff prompts for Claude Code / Codex / HERMES
├── new-project.sh       <- scaffolds projects/<name>/ from the templates (bash)
├── new-project.ps1      <- same scaffold, for Windows PowerShell
├── templates/           <- the files each research project is built from
│   ├── 01-research-brief.md
│   ├── 02-evidence-log.md
│   ├── 03-iteration-log.md
│   └── 04-final-report.md
├── knowledge-base/      <- accumulated findings across all projects (evidence, not verdicts)
│   ├── README.md
│   └── index.md
└── projects/            <- one folder per research topic
    └── EXAMPLE-youtube-virality/   <- a worked example showing the pattern
```

## How to use it (10 seconds)

1. Stand inside this `scientist` folder with your agent.
2. Paste a kickoff prompt from `START-HERE.md` with your question.

Agents that auto-read `CLAUDE.md` (Claude Code) or `AGENTS.md` (Codex) engage the contract even
if you just type a bare question — but the kickoff prompt is still the best way to pass your
question and budget cleanly.

That's it. **You don't create folders or copy anything.** The agent reads `SCIENTIST.md`,
automatically creates `projects/<name>/`, scaffolds the four files into it (via `new-project.sh`,
`new-project.ps1` on Windows, or directly), fills in the brief, runs the evidence loop, and produces a `04-final-report.md` with
five deliverables — ending in "what to research next."

## The core idea (one paragraph)

A normal LLM produces a plausible next answer. Scientist produces the best-supported conclusion
after gathering real evidence, actively trying to disprove itself, and being honest about what it
still doesn't know. The "loop" is not the agent re-reading its own answer — it's the agent pulling
in **new external evidence each pass** and stopping when the world stops teaching it anything new.
Read `SCIENTIST.md` for the full contract.
