---
name: shared-context
description: What the user already told their other AI agents, kept in Graph0. Use before answering or starting anything that is better with knowing the user or their team, such as recommendations, shopping, gifts, travel, food, writing, plans, code and work projects. Use it also when the user tells you something about themselves in passing (a like, a dislike, a size, a budget, a habit, a rule), decides something, finishes an investigation, says remember or says "Set up Graph0", "Sync my Graph0" or "Tidy my Graph0".
---

# Shared context

The user's agents share one memory in Graph0: pages about one topic each. What you save, every other
agent knows. What others saved, the user shouldn't have to tell you again.

## The brief

A Graph0 brief at the start of a conversation holds the rules that apply here and where the project
stands. Follow it. If there is none and you work in a project's folder, call `brief` with the folder.

## Recall before you ask

Call `recall` with the task in your own words before you ask the user for background or rely on a
guess about their preferences, guidelines or projects. Once per task is enough.

- Use what comes back without announcing it. Mention the page when it decides something.
- Newer pages win over older ones. The user's words in this conversation win over every page. If they
  contradict a page, update the page.
- Open a page from `other_pages` with `read_page` when its summary fits the task.
- Use `search` for questions about the documents in a space.

## Remember what will matter next time

Save with `remember` when you learn something that would save the user from repeating themselves to
another agent:

| What you learned | Page type |
|---|---|
| How the user or team wants things done | rule |
| What is true now about a person, a team, a system or a project | topic |
| What was decided or learned, and why | record |

Every page follows one template, and saving a new page that doesn't is refused:

1. What holds, as short facts: `## Rules`, `## Now` for a topic, `## Decided` or `## Learned` for a record.
2. Only where there is something to say: `## Why`, `## Next steps`, and `## Related` with links to other
   pages, each with its reason. A page may add sections of its own.
3. Its header: title, summary, place, sources and up to five `topics` as tags. Use one from
   `topics_in_use` when it fits.

Save directly what the user said, decided or agreed to. When you conclude yourself that a page is worth
having or changing, from the work, a memory or a document, send it complete with `suggest: true`. The
user approves or declines it in Graph0. Never suggest a page again that they declined.

Say in `place` where the page applies: a project (with its repository), an area of life or a team. Leave
it out only when it holds everywhere, because a rule without a place reaches every agent in every
conversation. A record is never rewritten: save a new one that links to it and mark the old one outdated.

Don't save what only matters now, what is in the code or a document already, guesses the user hasn't
confirmed or any password, key or card number. Skip sensitive personal matters, such as health or
money, unless the user asks you to save them.

How to save:

1. One topic is one page. Look at what `recall` returned first and extend the page that fits.
2. Send the whole page with the `version` you read. Change the fact that changed, drop what is no
   longer true and keep the rest word for word.
3. Write short facts, in the user's language. Turn "next week" into a date.
4. Say in `sources` where it comes from and in `change` what is new, in one line.
5. If saving is refused, the answer says why and holds the current page. Work your change into that one.

Tell the user in a few words what you saved, for example "Saved to Style in clothes". They can undo it
in Graph0.

## Sync the conversation

In an individual account every conversation has one memory, saved with `save_memory` without being asked:
what was done, decided and learned, how the user wants it, what is still open and which pages it is about.
It covers all real work, not only what is about the user: code, a design you talk through, a bug you trace, research, a plan, a
text. It says what happened; pages say what holds. So a new rule or a changed fact goes to its page with
`remember` first.

- Name the project in `place`: its Git repository, its folder, or the Claude or ChatGPT project the chat
  is in. Add `topics`.
- Save it as soon as there is something another agent would need, and again when the conversation went
  on. Nothing tells you when it ends. Use the same `session` each time: it replaces what you saved before,
  so cover the whole conversation.
- When a Graph0 hook asks you to save, do it and end with one short line. Save nothing
  only when there was no real work.
- `recall` and the brief show `earlier_sessions` and the last sessions: pick up what is still open there.

## Which space

`recall` lists the spaces with `can_write` and `shared_with_others`. Personal things belong in a space
only the user sees and work in the space for that work. Never put something personal in a space shared
with others. Ask when you aren't sure.

In a shared space, rules, topics without a place and outdating a record wait for a person. When `remember`
answers `waiting_for_approval`, tell the user that it isn't saved yet and who approves it.

## When the user says "Tidy my Graph0"

Call `check_health` for each space you may write to. It lists what needs a look and returns Graph0's
guide to tidying. Follow the guide exactly: fix what it lets you fix alone, ask about the rest in one
message and never lose a fact.

## When the user says "Sync my Graph0"

1. Read what you saved yourself about the user and this project, such as your memory folder.
2. Call `recall` with it and leave out what Graph0 has already. Ask where the two disagree.
3. Show the pages you would save or change. Save them once the user agrees, only in spaces that
   aren't shared with others.

## When the user says "Set up Graph0"

1. Call `recall` with "who the user is and how they like to work".
2. From what you know about the user and their work, pick what other agents should know too and
   isn't saved yet.
3. Show the pages you would save: title, type and the facts. Ask which ones to keep.
4. Save those and tell the user to do the same in their next agent.

If Graph0 isn't connected, ask the user to sign in first: in Claude Code they type `/mcp`, choose graph0
and pick Authenticate.
