#!/bin/bash
# Agile status reminder for Claude Code session start.
# Prints one line when AGILE-CODE-STATUS.md is missing or older than three days.
# Prints nothing when the report is three days old or newer.
# Read only: it looks at one file's date and changes nothing.
#
# Usage:
#   agile-status-reminder.sh          JSON for a SessionStart hook (shown to Mike)
#   agile-status-reminder.sh --plain  the bare line, for adding to an existing script
# AGILE_STATUS_FILE=<path> overrides where the report is looked for (used for tests).
# AGILE_STATUS_NOW=<epoch seconds> overrides the current time (used for tests).

MAX_DAYS=3

find_report() {
  if [ -n "$AGILE_STATUS_FILE" ]; then
    printf '%s\n' "$AGILE_STATUS_FILE"
    return
  fi
  local f
  for f in "$HOME"/Library/CloudStorage/GoogleDrive-*/"My Drive"/agile/AGILE-CODE-STATUS.md \
           "$HOME/Google Drive/My Drive/agile/AGILE-CODE-STATUS.md" \
           "$HOME/Google Drive/agile/AGILE-CODE-STATUS.md"; do
    if [ -f "$f" ]; then
      printf '%s\n' "$f"
      return
    fi
  done
  printf '%s\n' "$HOME/projects/agile-site/AGILE-CODE-STATUS.md"
}

file_mtime() {
  # macOS stat first, then GNU stat. Keep only an answer that is a plain number,
  # because GNU stat accepts "-f %m" without failing and prints something else.
  local m
  for m in "$(stat -f %m "$1" 2>/dev/null)" "$(stat -c %Y "$1" 2>/dev/null)"; do
    case "$m" in
      ''|*[!0-9]*) ;;
      *) printf '%s\n' "$m"; return ;;
    esac
  done
}

REPORT="$(find_report)"
NOW="${AGILE_STATUS_NOW:-$(date +%s)}"

if [ ! -f "$REPORT" ]; then
  LINE="Your Agile status report is missing. Type: update Agile status"
else
  MTIME="$(file_mtime "$REPORT")"
  case "$MTIME" in
    ''|*[!0-9]*) exit 0 ;;  # could not read the date: stay silent rather than nag
  esac
  AGE=$(( NOW - MTIME ))
  if [ "$AGE" -le $(( MAX_DAYS * 86400 )) ]; then
    exit 0
  fi
  DAYS=$(( AGE / 86400 ))
  LINE="Your Agile status report is $DAYS days old. Type: update Agile status"
fi

if [ "$1" = "--plain" ]; then
  printf '%s\n' "$LINE"
else
  printf '{"systemMessage":"%s","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$LINE" "$LINE"
fi
exit 0
