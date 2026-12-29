# Graph0

Tell one agent and they all know. Graph0 keeps the rules, decisions and project notes you share with your
AI agents, so the next agent starts from them instead of asking you again.

## What it does

- **Brings what applies.** At the start of a session your agent gets the rules for the folder you work in
  and where that project stands.
- **Saves what matters.** When you state a rule, decide something or finish an investigation, your agent
  saves it as a page. In an individual account it also saves a detailed summary of every conversation with
  real work in it, without asking each time: what you talked through, what was decided and learned, what is
  still open and the project it belongs to.
- **Keeps you in charge.** Every save shows up in Graph0 under Activity, says which agent made it and can be
  undone. You choose which spaces an agent may use and whether it may save.

## Set up

In Claude Code:

```
/plugin install graph0 --marketplace titenkov/graph0-plugin
```

Then type `/mcp`, choose graph0 and pick Authenticate. New users create an account in the same step. Say "Set
up Graph0" and the agent shows you what it would save first.

Or ask Claude to do it: "Set up Graph0 for me. Follow https://graph0.com/agent-setup.md". It gives you a link
and a code to confirm and installs the plugin with a key of its own.

Try it with:

- "Remember that we use Conventional Commits in this repository."
- "What did we decide about load balancing?"
- "Tidy my Graph0."

## What it runs and sends

The plugin contains a skill, the address of the Graph0 server (`https://app.graph0.com/api/mcp`) and, for
Claude Code and Codex, hooks. It runs no code on your machine and sends nothing until you
sign in or an agent installs it with a key.

The optional setting `key` holds that key. Claude Code keeps it with its other credentials and the plugin sends
it only to the Graph0 server, as the `X-Graph0-Key` header. You can revoke it in Graph0 under Account settings.

| When | What is sent to Graph0 |
|---|---|
| You send a message (hook) | The folder you work in and the session's id, to get the brief once per session |
| The conversation is cleared or compacted (hook) | The folder, to get the brief again |
| The agent finishes a turn (hook) | The session's id, to learn whether there is something new to save |
| The agent calls a Graph0 tool | What it asks for or saves, as you see in the tool call |

The hooks never send your messages. When a session has gone on for a while, the last hook asks the agent to
save a summary of it. To stop that, connect Graph0 with read-only access.

Graph0 stores your data in the EU. Read the [privacy policy](https://graph0.com/privacy) and
[terms](https://graph0.com/terms), or write to support@graph0.com.
