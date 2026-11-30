# LLM Council CLI

*One chairs. Two build. You ship.*

**Claude Code leads. Codex and Antigravity build. You talk to one of them.**

LLM Council CLI is a single macOS Terminal window that runs three coding agents side by side with `tmux`.
Claude plans the work, pastes tasks into the other two agents, reviews what they changed, sends
corrections, and reports back to you.

> **Status: early and experimental.** It is built from shell scripts and a rules file. It has not yet
> been tested on a clean Mac, and the CLIs it drives change often. Expect rough edges.

```text
┌─ CLAUDE CODE ────┬─ ANTIGRAVITY ────┬─ CODEX ──────────┬─ MISSION CONTROL ─┐
│   (banner)       │   (banner)       │   (banner)       │ Needs you         │
├──────────────────┼──────────────────┼──────────────────┤ Team: who is busy │
│  Lead            │  Engineer        │  Engineer        │ Tasks and states  │
│  plans, reviews  │  builds its      │  builds its      │ Models            │
│  ← you type here │  assigned files  │  assigned files  │ Checks, server    │
└──────────────────┴──────────────────┴──────────────────┴───────────────────┘
```

## Quick start

You need a Mac (macOS 13+) and your own accounts for Claude, ChatGPT (Codex) and Google
Antigravity.

Open **Terminal**, paste, press Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/hriday-patel19/llm-council-cli/main/install.sh | bash
```

Then double-click **LLM Council CLI** on your Desktop.

Prefer to read before you run? Good idea:

```bash
git clone https://github.com/hriday-patel19/llm-council-cli.git
cd llm-council-cli
less install.sh LLM-Council-CLI.command
bash install.sh
```

**Downloaded a zip?** Unzip it, type `bash ` in Terminal, drag `install.sh` into the window, press
Enter. Double-clicking a downloaded script is blocked by macOS because it is not signed by an Apple
developer account (System Settings → Privacy & Security → **Open Anyway** also works).

### First start

1. Anything missing is listed (Apple developer tools, Homebrew and tmux, Claude Code, Codex,
   Antigravity). Press Enter to install from the official sources.
2. Your browser opens to sign in to Claude and Codex. Antigravity asks inside its own pane.
3. One question: trust your whole home folder? The default is **No**.
4. Pick a project folder.
5. Wait for **Team is ready**, then type your task in the left pane.

Closing the window stops the whole team.

## How it works

1. **You** describe what you want to Claude.
2. **Claude sizes the job.** Small fixes go to one engineer; larger work is split, with one owner
   per file and the interfaces between pieces written out first.
3. **Claude pastes each task** into an engineer's chat (tmux paste buffer, not your clipboard).
4. **Claude goes idle.** A plain shell script watches the engineers' screens, using no AI tokens,
   and Claude Code's `asyncRewake` Stop hook wakes Claude when an engineer finishes, asks a question,
   shows a prompt, or stops. Nothing is typed into your input box.
5. **Claude reviews** the actual diff and runs tests, lint and build. Failed work goes back with
   specific corrections.
6. **Claude reports** what was done, what was checked, and what was not.

Mission Control, the right column, shows live state, the task board, models, check results and any
question waiting for you.

## Why three agents instead of one?

Claude Code, Codex and Antigravity are each capable on their own, and for a small change **one of
them alone is the better choice**: faster, cheaper and simpler. LLM Council CLI is for work big enough to
benefit from a second pair of hands and an independent review.

| | One agent alone | LLM Council CLI |
|---|---|---|
| **Who reviews the code** | The same agent that wrote it | A different model reviews the engineers' diffs |
| **Parallel work** | Depends on the tool | Two engineers on separate files while the lead plans and reviews |
| **Usage limits** | All on one plan | Implementation is spread across three plans |
| **Context** | One long conversation holds everything | The lead holds the plan; each engineer holds its own code |
| **Who you talk to** | That agent | Only Claude |
| **Setup** | Simple | More moving parts |
| **Total tokens used** | Lower | **Higher**: planning, briefing and review all cost extra |
| **Small tasks** | **Faster** | Slower, because of the hand-off |

What each setup is like on its own, and what the team adds:

- **Claude Code alone:** one agent plans, writes and checks. In LLM Council CLI, Claude spends its effort on
  planning and reviewing, and the typing happens on your other plans. Claude Code also has its own
  subagents and agent teams; those run Claude models, while this mixes three vendors.
- **Codex alone:** one agent, one vendor's judgement. In the team, its output is checked by a
  different model family before you see it.
- **Antigravity alone:** the same trade-off. In the team it works to a written brief with explicit
  acceptance criteria, and gets corrections when it misses them.
- **Three terminals by hand:** possible, but you are the one copying tasks, watching three screens
  and stopping them editing the same file. LLM Council CLI does that part.

These are design intentions, not benchmark results. We have not measured that the team produces
better code than a single agent. If you measure it, please share what you find.

## What it changes on your computer

Read this before running it.

- The project folder you pick is marked **trusted** in all three tools.
- It asks **once** whether to trust your whole home folder too. Default: **No**. Settings files are
  backed up if you say yes.
- Codex starts with `--approve-for-me` and Antigravity with `--mode auto`, so routine commands run
  without asking you.
- Claude's Edit and Write tools are blocked outside `.llm-council/`. Shell commands that change files are
  forbidden by its rules but **not** technically blocked.
- Claude is pre-allowed to run tmux and a few read-only commands. Others still ask you.
- A `.llm-council/` folder is created in your project and rebuilt at every start.
- The installer copies the app to `~/LLM-Council-CLI` and adds an icon to your Desktop.

AI agents run commands and change files. **Use it on projects that are committed to git or backed
up**, and do not point it at folders with secrets you would not share with these services.

The rules tell the agents not to commit, push or deploy unless you ask. That is an instruction to a
model, not a guarantee.

## Customising

- `~/LLM-Council-CLI/LLM-COUNCIL-RULES.md`: how Claude leads (planning, task format, review checklist, models).
- `~/LLM-Council-CLI/LLM-Council-CLI.command`: layout, banners, sidebar, the watcher, how each CLI is started.

Restart LLM Council CLI after editing.

## Troubleshooting

| Problem | Try |
|---|---|
| "cannot be opened" or "damaged" | Run `bash install.sh` from Terminal instead of double-clicking |
| A tool is "not available" after install | Close the window and open LLM Council CLI again |
| Claude says an engineer needs you | Click that pane and press the key Claude names |
| Claude seems asleep | Type any message to it |
| A CLI rejects an option | Update it: `claude update`, `codex update`, `agy update` |

## Uninstall

Delete `~/LLM-Council-CLI`, the **LLM Council CLI** Desktop icon, and any `.llm-council/` folders in your projects. The
CLIs, tmux and Homebrew stay installed.

## Contributing

Issues and pull requests are welcome, especially reports from a clean Mac, Intel Macs, and
measurements comparing the team with a single agent.

## License and trademarks

Not related to other projects named "LLM Council", such as Andrej Karpathy's `llm-council`, where
models answer a question and rank each other. Here the council builds code.

MIT, see [LICENSE](LICENSE).

This is an independent project, not made or endorsed by Anthropic, OpenAI or Google. Claude, Claude
Code, Codex, ChatGPT, Antigravity, and the related names, logos and mascots belong to their owners.
The MIT license covers this project's code and text, not those marks or the banner artwork based on
them.
