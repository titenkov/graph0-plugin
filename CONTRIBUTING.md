# Contributing

Thanks for helping make Graph0 better. This repository holds only the plugin: the MCP server address
and the skill that tells agents when to recall, remember and tidy. The server and the app are a hosted
service and aren't open source.

## What helps most

- **An agent did the wrong thing.** It saved something it shouldn't have, didn't recall when it should
  have or wrote a messy page. Open an issue with the client, the model, what you said and what it did.
  Leave out anything private.
- **A change to the skill.** Open a pull request that edits
  `plugins/graph0/skills/shared-context/SKILL.md` and say which behaviour it fixes. Show it working: what
  you asked before and after the change.
- **A client we don't cover.** Add its setup to the README.

## Writing the skill

The skill is read by every agent on every task, so each line costs something.

- Describe what Graph0 is for and when to use it. Don't script the agent step by step.
- Short sentences, plain words, no comma before "and" or "or".
- Keep it under 150 lines.

## Checks

Before you open a pull request:

```
claude plugin validate .
claude/build.sh
claude plugin validate claude/graph0
```

CI runs the same check on every pull request.

## Releases

Bump `version` in `plugins/graph0/.claude-plugin/plugin.json`, `plugins/graph0/.codex-plugin/plugin.json` and
`openai/plugin.json`, run `claude/build.sh`, add a line to `CHANGELOG.md` and tag the
commit `vX.Y.Z`.
