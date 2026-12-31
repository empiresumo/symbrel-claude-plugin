---
name: record-decision
description: Records a decision in your team's decision log in Symbrel, as a request that a person approves. Use when the user asks to log, record, save or change a company decision or policy, or clearly commits to a lasting one ("from now on", "we've decided"). Not for ideas, questions or brainstorming.
---

# Record a decision

A DR (decision request) is a suggested change. It becomes the current decision only when a person settles it, which means approves it.

1. Call `get_connection_context`. If access is read-only, say that an owner can allow opening DRs in Symbrel, and stop.
2. Follow `decisionCapture.mode`:
   - `manual`: open a DR only when the user asks for one.
   - `suggest`: offer once, and open it after a yes. A direct request to record it is already a yes.
   - `draft`: open it when the user has clearly decided and the category is enabled.
3. Call `get_company_context` and look for a decision on the same subject.
   - Already recorded with the same meaning: say so and stop.
   - Recorded with a different meaning: reuse its ID and its current version as `baseVersion`, and keep the dependencies that still apply.
   - New: use an ID like `project/area/short-name`, with an area that already exists, and `baseVersion` 0. If no area fits, ask before adding one.
4. Write the decision in the user's terms. Keep the reason short and factual. Leave out secrets, personal data and chat transcripts.
5. Call `propose_decision`. Give the user the DR number and the review link it returned, and what the change affects.

If the user says no, drop it. If the call fails, say "not saved" and do not store the decision anywhere else. If you cannot tell whether it worked, check before trying again.

If someone asked for changes to a DR you opened, read it with `get_decision_request`, agree the new text with the user, and send it with `revise_decision_request` instead of opening another.
