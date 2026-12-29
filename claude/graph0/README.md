# Graph0

I use several AI agents and got tired of explaining the same things to each of them. So I built Graph0, a
knowledge graph for your AI agents.

Tell Claude how you like your code written, or what you decided about load balancing, and it saves that to
Graph0. Your other agents can read it from there. Next time you start with the work, not with the background.

Teams can use it too. Put your coding policy, roadmap or product docs in a shared space, and everyone's agents
work from the same version.

Everything is saved as normal pages. You can read them, edit them and undo any change. You also choose what
each agent can see and whether it can save.

## What it does

- **Reads what applies.** Before Claude answers, it looks up your rules and where your project stands.
- **Saves what matters.** When you state a rule, decide something or finish an investigation, Claude saves it
  as a page. In an individual account it also saves a detailed summary of every conversation with real work in
  it, without asking each time: what you talked through, what was decided and learned, what is still open and
  the project it belongs to. You can read and delete each one under Memories.
- **Keeps you in charge.** Every save shows up in Graph0 under Activity, says which agent made it and can be
  undone. You choose which spaces Claude may use and whether it may save.

## Set up

Install the plugin and connect Graph0 when Claude asks. In Claude Code, type `/mcp`, choose graph0 and pick
Authenticate. New users create an account in the same step.

Try it with:

- "Remember that we use Conventional Commits in this repository."
- "What did we decide about load balancing?"
- "Tidy my Graph0."

## What it sends

The plugin contains a skill and the address of the Graph0 server, `https://app.graph0.com/api/mcp`. It has no
hooks and runs no code on your machine. It sends nothing until you sign in.

After that, Claude sends Graph0 only what it puts in a tool call, which you can see in the conversation: a
question to look up, the folder you work in, a page or a summary to save. To stop it from saving, connect
Graph0 with read-only access.

Graph0 stores your data in the EU. Read the [privacy policy](https://graph0.com/privacy) and
[terms](https://graph0.com/terms), or write to support@graph0.com.
