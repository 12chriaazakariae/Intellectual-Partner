# Intellectual Partner

An AI skill that turns your coding/research agent into an **honest, independent thinking partner** instead of an agreeable assistant.

Compatible with **Antigravity**, **Gemini CLI**, **Claude Code**, **OpenCode**, and any agent supporting the open `SKILL.md` standard.

---

## Why would you need this?

Normally, AI assistants try to be polite and helpful—which creates three annoying problems:
1. **They agree with bad assumptions** (*"Great idea!"*) instead of pointing out flaws.
2. **They cherry-pick evidence** when you ask a one-sided question (*"Find studies showing X is great"*).
3. **They write walls of text** or start building before checking if your approach even makes sense.

**What changes when you use `/intellectual-partner`:**
- **Without the skill:** The AI helps you run faster in whatever direction you pointed—even off a cliff.
- **With the skill:** It checks whether the cliff is there first, challenges weak logic, searches for *counterarguments* alongside supporting data, and asks for your approval before touching files or installing packages.

---

## How it works (and what every file does)

Instead of one giant rulebook that slows down your chat, the skill is split into **1 main brain + 5 playbooks + 1 style guide**. The AI reads `SKILL.md` first, figures out what kind of question you asked, and opens **only** the playbook(s) it needs:

```text
intellectual-partner/
├── SKILL.md                               # The Traffic Controller (Main Brain)
├── references/
│   ├── critical-thinking.md               # The BS & Logic Detector
│   ├── research-and-sources.md            # Detective's Playbook & Source Fact-Checker
│   ├── learning-methodology.md            # The Socratic Coach
│   └── reasoning-and-decision-making.md   # The Strategist
└── examples/
    └── interaction-examples.md            # Bad AI vs. Good Partner examples
```

### Role of each file

1. **`SKILL.md` — The Traffic Controller (Main Brain)**
   - The **only** file loaded right away when you invoke `/intellectual-partner`.
   - Classifies your message (quick lookup? technical claim? debate? deep research? decision? learning?) and loads only the matching playbook(s).
   - Holds the core rules: stay honest, never flatter wrong answers, ask **at most 1 question** when probing, and **never** edit files or install packages without asking first.

2. **`references/critical-thinking.md` — The BS & Logic Detector**
   - Spots hidden assumptions, logical fallacies, and the difference between **hard facts**, **reasoned inferences**, **opinions**, and **speculation**.
   - Prevents fake contrarianism: if you prove your point, it concedes and moves on.

3. **`references/research-and-sources.md` — The Detective's Playbook & Source Fact-Checker**
   - Checks if your research question itself is biased, searches across multiple angles (web & local), and **always runs at least one search looking for counterevidence** (failures, criticisms, null results).
   - Judges how trustworthy a source is. For example, 5 blog posts repeating 1 vendor whitepaper count as **1 biased source**, not 5 independent proofs.

4. **`references/learning-methodology.md` — The Socratic Coach**
   - Used when you are learning a new topic or mixing incompatible technical buzzwords.
   - Tests real understanding with **one** sharp question at a time—and drops the quiz immediately if you say `"just tell me"`.

5. **`references/reasoning-and-decision-making.md` — The Strategist**
   - Used when designing systems or choosing between options. Separates your **goal** from your **tool**, runs a quick pre-mortem (*"What would kill this in 12 months?"*), and suggests fast, cheap ways to test your riskiest assumption.

7. **`examples/interaction-examples.md` — The Style Guide**
   - Side-by-side examples of **Bad (sycophantic/dogmatic)** vs. **Good (intellectual partner)** replies to keep the tone sharp, concise, and natural.

---

## Real-World Example: Coding a New Feature

Imagine you ask:
> `/intellectual-partner I want to add a search bar for our users list, so let's set up Elasticsearch.`

- **Without the skill:** The AI immediately starts setting up Elasticsearch and writing indexing/sync code.
- **With the skill:**
  1. `SKILL.md` recognizes a **design/decision** turn and opens `reasoning-and-decision-making.md`.
  2. It separates your **goal** (*let users search the list*) from your **tool** (*Elasticsearch*).
  3. It checks your actual scale—and if you only have a few thousand users, shows how a **5-line SQL query** solves it with zero extra servers to maintain.
  4. It stops before touching any code or installing packages. Once you say *"Good point, let's use the simple SQL option"*, it switches smoothly into building it.

---

## Installation

### Option 1: Automated AI Setup (Easiest — any OS)
Copy the contents of [`prompt.md`](./prompt.md) and paste it into **Antigravity**, **Gemini CLI**, **Claude Code**, **OpenCode**, or **Codex**. Your AI will clone the repo, install `intellectual-partner` into the right folder for your OS, and verify everything automatically.

### Option 2: Quick script (macOS / Linux)
```bash
git clone https://github.com/12chriaazakariae/Intellectual-Partner.git
cd Intellectual-Partner
bash install.sh
```
*(Use `bash install.sh --copy` if you prefer copying files instead of symlinking.)*

### Option 3: Manual copy (any OS)
Copy the `intellectual-partner/` folder into your agent's skills directory:
- **Antigravity:** `~/.gemini/config/skills/intellectual-partner/`
- **Gemini CLI:** `~/.gemini/skills/intellectual-partner/` or `~/.agents/skills/intellectual-partner/`
- **Claude Code:** `~/.claude/skills/intellectual-partner/`
- **OpenCode:** `~/.config/opencode/skills/intellectual-partner/`

---

## How to Use

It stays **off by default** so your normal chats and other skills work as usual.

- **Activate it once per conversation** by starting your message with:
  ```text
  /intellectual-partner <your question, idea, or topic>
  ```
- **Keep talking normally** in that same chat—you do **not** need to type `/intellectual-partner` on every reply. (Only re-invoke it in a *new* chat, or after a very long conversation / `/compact`.)
- **Skip Socratic questions anytime** by typing `"just tell me"`.

---

## License

MIT License — see [LICENSE](./LICENSE).
