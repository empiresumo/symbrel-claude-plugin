#!/bin/sh
# Reminds the agent to keep Symbrel up to date, in Claude Code and Codex. It never reads your files,
# sends nothing anywhere and keeps only an empty marker file per session. Any problem ends quietly:
# a reminder must never stop someone's work.
input=$(cat)
session=$(printf '%s' "$input" | tr '\n' ' ' | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([A-Za-z0-9_-]*\)".*/\1/p')
[ -n "$session" ] || exit 0
folder="${CLAUDE_PLUGIN_DATA:-${PLUGIN_DATA:-}}"
[ -n "$folder" ] || exit 0
folder="$folder/work"
changed="$folder/$session.changed"
reminded="$folder/$session.reminded"

case "$1" in
  start)
    # Markers of old sessions are of no use.
    [ -d "$folder" ] && find "$folder" -type f -mtime +7 -exec rm -f {} + 2>/dev/null
    printf '%s\n' 'Symbrel holds the current company decisions and the work reported by other assistants. If this session is company work and Symbrel is connected, call get_connection_context and get_company_context before you start, and check that nobody has done the work already. Call register_task when you start and report_work before you finish, without being asked.'
    ;;
  changed)
    # Of the shell commands, only saving or publishing work counts.
    if printf '%s' "$input" | grep -q '"tool_name"[[:space:]]*:[[:space:]]*"Bash"'; then
      printf '%s' "$input" | grep -Eq 'git [^"]*(commit|push)|gh pr (create|merge)' || exit 0
    fi
    mkdir -p "$folder" 2>/dev/null && : >"$changed" 2>/dev/null
    ;;
  recorded)
    rm -f "$changed" "$reminded" 2>/dev/null
    ;;
  stop)
    # Once for each piece of work: not again until it has been recorded and something else changes.
    [ -f "$changed" ] && [ ! -f "$reminded" ] || exit 0
    printf '%s' "$input" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0
    : >"$reminded" 2>/dev/null || exit 0
    printf '%s\n' '{"decision":"block","reason":"Reminder from Symbrel: this session changed something and has not recorded it. If it is company work and Symbrel is connected, call report_work now (register_task first if there is no task) with what is done, what is left and a link, so another agent does not repeat it. Report only what you know happened. If it is not company work, or Symbrel is not connected, finish without mentioning this reminder."}'
    ;;
esac
exit 0
