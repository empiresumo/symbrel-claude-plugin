# Symbrel for Claude

Symbrel is a shared decision log for teams that work with AI. It keeps your company's decisions in one place, each with its own version and history, and a person approves every change. This plugin connects Claude to them, so Claude works from what your company has actually decided and not from an old chat.

## What you can ask

- "Check our decisions before you plan the pricing page."
- "Does this contradict anything we have decided?"
- "We've decided to stop offering refunds after 30 days. Record it."
- "Why do we charge 49, and since when?"
- "Settle DR-12."
- "What did we decide about pricing, and who approved it?"
- "Log this: we only ship on Tuesdays from now on."

## What is included

| Skill             | What it does                                                                            |
| ----------------- | --------------------------------------------------------------------------------------- |
| `check-decisions` | Reads the current decisions for your project and points out conflicts and past versions |
| `record-decision` | Turns a decision you have made into a decision request (DR) for a person to review      |
| `settle-decision` | Approves a DR when you tell it to, if the owner has allowed this for your connection    |
| `realign-work`    | Finds work that relies on a decision that has changed, and brings it up to date         |

The plugin also connects Claude to the Symbrel MCP server at `https://symbrel.com/mcp`.

## Get started

1. Create a free workspace at https://symbrel.com/login?new=1. Symbrel is in limited preview.
2. Install the plugin and connect the `symbrel` server. In Claude Code, run `/mcp` and choose it.
3. Sign in to Symbrel in the browser and choose what Claude may read. There is no key or token to copy.
4. Ask Claude: "Which Symbrel projects can you see?"

## Who decides

A decision request changes nothing until an authorized person approves it. Approving from the chat is off by default. The workspace owner turns it on for each connection, and Claude may then approve a request only when you tell it to, by naming the request or by clearly saying yes when Claude asks about it.

## Data and permissions

- The plugin contains instructions and one server address. It runs no scripts or hooks and installs no packages.
- Claude sends Symbrel what its tools need: the project it is reading, the text of a request or comment, the words you used to approve a request, and, only after you say yes, a task title and a short report of what is done, what is left and a link. Claude asks once per session before it records any work, and people with access to that project in Symbrel can see the report. It does not send your files or the whole conversation.
- Symbrel returns only the projects you authorized. You can disconnect Claude at any time in Symbrel, under Agents & tasks.
- Do not put passwords, keys or sensitive personal data in a decision.

[Privacy policy](https://symbrel.com/privacy) · [Terms](https://symbrel.com/terms) · [Support](https://symbrel.com/support)
