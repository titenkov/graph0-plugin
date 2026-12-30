<div align="center">

<img src="assets/logo.png" alt="Graph0" width="96" height="96" />

# Graph0 plugin

**Tell one agent and they all know.**

Shared context for Claude, ChatGPT, Codex, Cursor and every other agent you use.

[![License: MIT](https://img.shields.io/badge/license-MIT-black.svg)](LICENSE)
[![MCP](https://img.shields.io/badge/MCP-Streamable%20HTTP-black.svg)](https://modelcontextprotocol.io)
[![Website](https://img.shields.io/badge/graph0.com-black.svg)](https://graph0.com)

[Website](https://graph0.com) · [Install](#install) · [Tools](#tools) · [Support](https://graph0.com/support) · [Privacy](https://graph0.com/privacy)

</div>

---

You tell Claude you prefer linen over wool. Next week you ask ChatGPT for a shirt and it already knows.

Graph0 keeps what your agents learn about you, your work and your team as short Markdown pages, one
topic each. Every agent you connect reads them before it asks you again and updates them when something
changes. You can read, edit and undo every page in [Graph0](https://app.graph0.com).

This repository holds the plugin for Claude Code and Codex: the Graph0 MCP server, hooks that open each
session with a brief and save what came out of it, and a skill that tells the agent when to recall, when to remember and how to tidy up. Other clients connect to the same
server directly.

## Install

Ask your agent to do it, whether or not you have an account:

> Set up Graph0 for me and sign me up if I have no account. Follow https://graph0.com/agent-setup.md

It does the setup and tells you when to sign in.
Or do it yourself:

### Claude Code

Graph0 is in Claude's plugin directory:

```
/plugin install graph0@anthropic-plugin-directory
```

Then type `/mcp`, choose **graph0** and pick **Authenticate**. Graph0 opens in your browser: sign in with
your email, choose the spaces the agent may use and whether it may save.

This version has no hooks: it saves a conversation when you ask. To have Claude save by itself, add the prompt
from **Connect** in [Graph0](https://app.graph0.com) to `~/.claude/CLAUDE.md`. If you installed the plugin from
this repository before, keep it: it has hooks and works as it did. Don't install both.

### Codex

```
codex plugin marketplace add titenkov/graph0-plugin
codex plugin add graph0@graph0
```

Codex asks you to review the plugin's hooks before they run: type `/hooks` and trust them.

### Other clients

Everything else connects to the server without the plugin:

```
https://app.graph0.com/api/mcp
```

| Client | Where |
|---|---|
| Claude (web, desktop and mobile) | Search for Graph0 in [Claude's connectors](https://claude.ai/customize/connectors) |
| ChatGPT | Settings → Connectors → Create (developer mode) |
| Cursor | `~/.cursor/mcp.json`: `{ "mcpServers": { "graph0": { "url": "https://app.graph0.com/api/mcp" } } }` |
| VS Code | `.vscode/mcp.json`: `{ "servers": { "graph0": { "type": "http", "url": "https://app.graph0.com/api/mcp" } } }` |
| Any MCP client | A remote Streamable HTTP server. It signs in with OAuth 2.1 and dynamic client registration, or with an API key from [Settings](https://app.graph0.com/settings) as `Authorization: Bearer <key>` |

## First steps

Say **"Set up Graph0"**. The agent lists what it already knows about you that other agents should know
too, shows you the pages it would save and saves the ones you keep.

With the hooks or the prompt from Connect it then works by itself: the agent looks up the rules that apply and
where your project stands before it asks you for background, and saves what would spare you repeating
yourself. In an individual account it also keeps one memory per session, which you find under
Memories. Say **"Tidy my Graph0"** now and then: it fixes broken links and other safe things
on its own and asks you before it merges pages or marks one outdated.

## Tools

| Tool | What it does |
|---|---|
| `brief` | The rules that apply in a folder, where its project stands and a list of the rest |
| `recall` | What your spaces know about a task, as pages with the date they last changed |
| `read_page` | One page in full |
| `remember` | Saves what the agent learned to a page. Only with write access |
| `save_memory` | Saves notes on the work of a session: what was done, decided, learned and left open. Individual accounts, only with write access |
| `sync_session` | Tells the hooks when a session has something new to save |
| `check_health` | What needs tidying, with the guide to tidy it with you |
| `list_spaces` | The spaces the agent may open |
| `space_overview` | A space's instructions, pages and documents |
| `search` | Passages from pages and documents, with the file each comes from |
| `read_file` | One document in order |

## Pages

Each page has one of three types, so agents know what they are reading:

| Type | Holds |
|---|---|
| rule | How you or your team want things done |
| topic | What is true now about a person, a team, a system or a project |
| record | What was decided or learned and why |

A page applies everywhere or to one place: a project, an area of your life or a team.

Every change keeps the old version, who made it and why. In spaces shared with a team, changes to
rules, to topics without a place and to existing records wait for a person to approve them.

## What's in this repository

```
.claude-plugin/marketplace.json       the marketplace Claude Code and Codex install from
plugins/graph0/
  .claude-plugin/plugin.json          plugin name, version, links and the optional key
  .codex-plugin/plugin.json           the same for Codex, with its own hooks
  .mcp.json                           the Graph0 MCP server for Claude Code
  codex/mcp.json                      the same for Codex
  hooks/hooks.json                    brief and memories in Claude Code
  codex/hooks.json                    brief and memories in Codex
  skills/shared-context/SKILL.md      when to recall, remember and tidy
claude/graph0/                        the plugin for Claude's directory, without hooks and
                                      with a skill that asks before it saves a conversation
claude/build.sh                       copies its icon, license and version
openai/                               the package for OpenAI's plugin directory, without hooks
```

The plugin runs no code on your machine: its hooks only call Graph0's own MCP tools. Graph0 itself, the server and the app, is
a hosted service.

## Privacy

The plugin sends nothing until you sign in. After that, your agent sends what it looks up or saves. The version
with hooks, for Codex and earlier Claude Code installs, also sends the folder you work in and the session's id
with each message, never the message itself, and in an individual account it saves notes on every conversation
with real work in it. Your agent reads and writes only the spaces you
chose, and you can revoke it in [Settings](https://app.graph0.com/settings) at any time. Graph0 stores
your data in the EU and doesn't use it to train AI models. Details are in the
[privacy policy](https://graph0.com/privacy).

## Contributing

Ideas for the skill, bug reports and fixes are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first.
Report security issues as described in [SECURITY.md](SECURITY.md), not in a public issue.

## License

[MIT](LICENSE)
