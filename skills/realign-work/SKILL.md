---
name: realign-work
description: Finds and updates work that relies on a Symbrel decision that has changed. Use when the user asks what changed, whether work is still valid after a decision changed, or to track a task against the decisions it depends on.
---

# Realign work with the current decisions

Work is in drift when a decision it relies on has changed. To realign it is to bring it up to date.

- **What changed:** call `get_context_changes` with the last revision you read, then `get_company_context` for the current text. If you do not know the last revision, ask what period the user means, and use `get_decision_history` for the decisions involved.
- **Track new work:** when the user wants a task tracked, call `register_task` with the exact decision IDs and versions it uses. Tell the user the task number.
- **Check tracked work:** call `check_task`. If its status is `needs_review`, say which decision changed and offer to realign the task.

To realign a task:

1. Read `get_company_context` again.
2. Update the work itself, and show the user what you changed.
3. Call `revalidate_task` with the new versions and a short explanation.

Do not call `revalidate_task` before the work is updated. It records your own report, not proof that the work complies, so do not present it as a certification.
