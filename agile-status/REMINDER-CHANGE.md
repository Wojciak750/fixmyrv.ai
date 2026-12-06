# Agile status: what still has to be installed on Mike's Mac

Written December 6, 2026 by the cloud Claude Code session "Agile status to Drive".

That session ran in the cloud, not on the Mac. The Mac had no folder shared with it, so it could not read or change anything under /Users/mikewojciak. It did write the first real report straight into the Drive folder "agile" (AGILE-CODE-STATUS.md, Drive file id 1Qa3XHJ17V-h7-qor-G6vrJPmz27EelZi). The three changes below still need a Claude Code session on the Mac. Each one only adds; none removes or loosens an existing hook or guard. If a guard refuses any step, stop there and leave this file as the record. Do not work around the guard.

## 1. Repair the status skill

File: /Users/mikewojciak/.claude/skills/agile-status/SKILL.md

The new text is in agile-status/skill/SKILL.md in this repo. It was written without seeing the current skill, so do not paste it over blindly:
1. Copy the current folder to /Users/mikewojciak/.claude/skills/agile-status.bak-2026-12-06 first.
2. Read the current SKILL.md. Keep anything in it that is still true and not covered by the new text, such as exact paths or tool names.
3. Make the new rules win wherever the two disagree: notes are claims, every line is CHECKED or NOT CHECKED, read only toward every outside system, only the three named files are written.
4. Confirm the description line includes both "update Agile status" and "give me a status update".

## 2. Add the session start reminder

Script: agile-status/hook/agile-status-reminder.sh in this repo. Copy it into the same ops/bin folder that holds session-start.sh (settings.json shows that script's full path), and run `chmod +x` on it. The commands below assume that folder is /Users/mikewojciak/projects/agile-site/ops/bin. Change the path everywhere below if it lives somewhere else.

It prints one line when AGILE-CODE-STATUS.md is missing or older than three days, and nothing otherwise. It finds the report in ~/Library/CloudStorage/GoogleDrive-*/My Drive/agile/ first, then falls back to ~/projects/agile-site/.

Pick one of the two ways below, depending on whether ops/bin/session-start.sh is still in use. Check that by reading /Users/mikewojciak/.claude/settings.json.

Way A, preferred if session-start.sh is still wired and prints plain text. Add this line near the end of session-start.sh, before any final `exit`, and change nothing else in that file:

```bash
"$HOME/projects/agile-site/ops/bin/agile-status-reminder.sh" --plain || true
```

If session-start.sh prints JSON rather than plain text, use Way B instead, because a plain line mixed into JSON would break it.

Way B, a new small hook of its own. In /Users/mikewojciak/.claude/settings.json, add one more entry to the existing "SessionStart" list. Leave every entry that is already there exactly as it is:

```json
{
  "hooks": [
    {
      "type": "command",
      "command": "$HOME/projects/agile-site/ops/bin/agile-status-reminder.sh"
    }
  ]
}
```

If there is no "SessionStart" list yet, create `"SessionStart": [ <the entry above> ]` inside "hooks".

## 3. Test the reminder on the Mac with test copies, never the real report

```bash
R="$HOME/projects/agile-site/ops/bin/agile-status-reminder.sh"
T="$(mktemp -d)"
touch "$T/fresh.md"; AGILE_STATUS_FILE="$T/fresh.md" "$R" --plain        # expect no output
touch -t "$(date -v-5d +%Y%m%d%H%M)" "$T/old.md"
AGILE_STATUS_FILE="$T/old.md" "$R" --plain                                # expect: ... is 5 days old ...
AGILE_STATUS_FILE="$T/old.md" "$R" | python3 -m json.tool                 # expect valid JSON
rm -r "$T"
```

The cloud session ran the same tests on Linux and they passed. The macOS date-reading line (`stat -f %m`) could not be tested there.

## 4. Copies of the first report

The skill keeps two copies besides the Drive file: /Users/mikewojciak/projects/agile-site/PROJECT-STATUS.md and status-history/AGILE-CODE-STATUS-2026-12-06-1448.md. The cloud session could not write them. Once the Drive file has synced to the Mac, copy it to both places.
