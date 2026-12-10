# START-HERE — kickoff prompts

Just stand inside the `scientist/` folder with your agent and paste one of these — replace the
**Question** with yours. **You don't create a folder or copy anything; the agent does all setup
itself.** The prompt points the agent at `SCIENTIST.md` first — that file is what turns a normal
agent into the scientist, and it tells the agent to scaffold the project for you.

---

## Universal kickoff (works for Claude Code, Codex, or HERMES)

```
You are operating inside the Scientist workspace. Before doing anything else, open and fully
read SCIENTIST.md in this folder and follow it as a hard contract for this entire task.

Set the project up yourself (section 2.5): pick a short kebab-case name, create projects/<name>/,
copy the four templates in, and fill the brief. Don't ask me to make folders or copy anything.

Research question:
"<WRITE YOUR QUESTION HERE>"

Budget: <e.g. up to 8 evidence-gathering passes / ~30 min / stop earlier if saturated>.

Follow the loop protocol in SCIENTIST.md: frame the question, state a hypothesis, gather evidence
from multiple independent dated sources, actively try to DISPROVE your hypothesis every pass,
revise, and stop on saturation or budget. Log every pass in 03-iteration-log.md and every source in
02-evidence-log.md. Then produce 04-final-report.md with all five deliverables, every conclusion tagged
with a confidence tier and reason. Finally, add a dated, sourced entry to knowledge-base/index.md.

Do NOT give me a fast first answer. Do NOT invent a confidence percentage. If you cannot resolve
the question with available evidence, say so and tell me what would settle it.
```

---

## Short version (when you just want to go)

```
Read SCIENTIST.md and obey it. Set up the project yourself.
Question: "<...>". Budget: <...>. Run the full evidence loop, then write 04-final-report.md
with the five deliverables and update the knowledge base.
```

---

## Tips

- **Name the budget.** "Up to N passes" or "~30 minutes" or "stop when saturated." Without a cap,
  the loop can over-run. With one, it knows when to stop honestly.
- **One question per project.** If you have three questions, make three project folders. Mixing
  them muddies the evidence log.
- **For build/test questions**, tell it to actually prototype or run something — a real measured
  result beats more reading. SCIENTIST.md section 8 covers this.
- **Re-running later?** Point it at the existing project folder and say "continue the loop with
  fresh evidence." It will pick up the logs where they left off.
