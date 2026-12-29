# Changelog

## 0.5.1 (2026-12-29)

- `claude/graph0` is the plugin for Claude's directory. It has no hooks, which that directory takes only
  from Verified organizations. It saves a conversation only when you ask for it or agree, and it tidies pages
  only with you. The plugin you install from GitHub works as before.
- The package for OpenAI's directory has the same skill.

## 0.5.0 (2026-12-29)

- Agents save all real work, not only what is about you: a design you talk through, a bug, research.
  Each memory carries its project (repository, folder or Claude project) and topics as tags.
- Pages follow one template. Agents suggest pages they think are worth having, complete, and you approve
  them in Graph0.

## 0.4.2 (2026-12-29)

- An agent can sign you up to Graph0 and connect itself. In Claude Code it passes the key it collected
  with `--config key=…`. Without a key you sign in with your browser.
- Claude Code asks you to sign in once more after this update, because the server settings changed: type
  `/mcp`, choose graph0 and pick Authenticate.

## 0.4.1 (2026-12-29)

- The plugin folder has its own README and icon, which Claude's plugin directory shows.
- `openai/build.sh` builds the package for OpenAI's plugin directory. It has no hooks, which that directory
  doesn't take.

## 0.4.0 (2026-12-29)

- Each session becomes a memory in your individual account: what was decided, learned and left open.
  A hook asks the agent for it while the session runs, and the next session starts from it. Codex asks
  you to trust the changed hooks again.

## 0.3.0 (2026-12-29)

- A brief opens each session: the rules that apply in the folder you work in and where its project
  stands. Hooks for Claude Code and Codex fetch it from Graph0. Codex asks you to trust them once.
- Pages are now rules, topics or records. A page can apply to one project, area or team.
- "Sync my Graph0": the agent brings what it saved about you itself, after you agree.

## 0.2.0 (2026-12-19)

- "Tidy my Graph0": the agent calls `check_health` and follows Graph0's guide to fix what is safe and
  ask about the rest.
- First public release.

## 0.1.0

- The Graph0 MCP server and the shared-context skill: recall before asking, remember what matters and
  "Set up Graph0".
