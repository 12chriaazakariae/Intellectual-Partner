# Setup & Installation Prompt — `intellectual-partner`

Copy and paste everything below the line into your AI assistant (**Antigravity**, **Gemini CLI**, **Claude Code**, **OpenCode**, or **Codex**) to automatically install and verify the **`intellectual-partner`** skill on Linux, macOS, or Windows.

---

```markdown
You are installing the `intellectual-partner` skill from `https://github.com/12chriaazakariae/Intellectual-Partner.git` on my machine.

Follow these steps in order, verifying each step before moving to the next:

### Step 1: Detect OS & Installed AI Agents
1. Detect my operating system (Linux, macOS, or Windows).
2. Check which AI agent skill directories exist on my machine:
   - **Antigravity:** `~/.gemini/config/skills` (or `%USERPROFILE%\.gemini\config\skills` on Windows)
   - **Shared / Agents standard:** `~/.agents/skills`
   - **Gemini CLI:** `~/.gemini/skills`
   - **Claude Code:** `~/.claude/skills`
   - **OpenCode:** `~/.config/opencode/skills`
3. If none exist yet, ask me which AI tool I am using so you can create the right directory.

### Step 2: Clone (or Update) the Repository
1. Choose a clean folder for the repo (default: `~/Documents/Projects/Intellectual-Partner`, or ask me if I prefer another location).
2. If the folder already exists and is a git repo, run `git pull`. Otherwise clone:
   ```bash
   git clone https://github.com/12chriaazakariae/Intellectual-Partner.git ~/Documents/Projects/Intellectual-Partner
   ```
   *(If `git` is not installed, download and extract the repository archive from GitHub instead.)*

### Step 3: Install `intellectual-partner`
- **On Linux / macOS:** Run `bash install.sh` inside the cloned repository (or `bash install.sh --copy` if symlinks are not supported by the target tool).
- **On Windows:** Copy the `intellectual-partner` folder into every detected agent `skills` directory (backing up any existing `intellectual-partner` folder first rather than overwriting silently).

### Step 4: Verify Installation
Confirm that:
1. `SKILL.md` exists inside the target skill directory (e.g., `~/.gemini/config/skills/intellectual-partner/SKILL.md`).
2. Both `references/` (5 `.md` files) and `examples/interaction-examples.md` are present alongside `SKILL.md`.
3. `SKILL.md` starts with valid YAML frontmatter (`name: intellectual-partner`).

### Step 5: Report & Quick Test
Tell me:
1. Where `intellectual-partner` was installed.
2. That it stays **off by default** in normal chats, and can be activated once per conversation with:
   `/intellectual-partner <your question, idea, or topic>`
3. Give me one ready-to-paste example prompt I can try right now to test it.
```
