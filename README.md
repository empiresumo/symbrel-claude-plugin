# Symbrel for Claude

Symbrel keeps your company's decisions in one place, each with its own version and history. This plugin connects Claude to them, so Claude works from what your company has actually decided and not from an old chat.

## What you can ask

- "Check our decisions before you plan the pricing page."
- "Does this contradict anything we have decided?"
- "We've decided to stop offering refunds after 30 days. Record it."
- "Why do we charge 49, and since when?"
- "Settle DR-12."

## What is included

| Skill             | What it does                                                                            |
| ----------------- | --------------------------------------------------------------------------------------- |
| `check-decisions` | Reads the current decisions for your project and points out conflicts and past versions |
| `record-decision` | Turns a decision you have made into a decision request (DR) for a person to review      |
| `settle-decision` | Approves a DR when you tell it to, if the owner has allowed this for your connection    |
| `realign-work`    | Finds work that relies on a decision that has changed, and brings it up to date         |

The plugin also connects Claude to the Symbrel MCP server at `https://symbrel.com/mcp`.

## Get started

1. You need a Symbrel workspace. Symbrel is a limited preview: write to hello@symbrel.com for access.
2. Install the plugin and connect the `symbrel` server. In Claude Code, run `/mcp` and choose it.
3. Sign in to Symbrel in the browser and choose what Claude may read. There is no key or token to copy.
4. Ask Claude: "Which Symbrel projects can you see?"

## Who decides

A decision request changes nothing until an authorized person approves it. Approving from the chat is off by default. The workspace owner turns it on for each connection, and Claude may then approve a request only when you tell it to, by naming the request or by clearly saying yes when Claude asks about it.

## Data and permissions

- The plugin contains instructions, one server address and one small shell script, `hooks/work.sh`. It installs no packages.
- In Claude Code, that script runs through local hooks when a session starts, after Claude edits a file or runs a shell command, and when Claude is about to finish. It tells Claude to read your decisions, and reminds it once to record its work if something changed. It looks at the details of the step it runs after, does not open your files, sends nothing anywhere, and keeps only empty marker files, which it clears after seven days.
- Claude sends Symbrel what its tools need: the project it is reading, the text of a request or comment, the words you used to approve a request, and, for work that relies on your decisions, a task title and a short report of what is done, what is left and a link. It does this without asking each time. It does not send your files or the whole conversation.
- Symbrel returns only the projects you authorized. You can disconnect Claude at any time in Symbrel, under Agents & tasks.
- Do not put passwords, keys or sensitive personal data in a decision.

[Privacy policy](https://symbrel.com/privacy) · [Terms](https://symbrel.com/terms) · [Support](https://symbrel.com/support)
