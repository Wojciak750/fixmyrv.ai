---
name: agile-status
description: Writes the Agile RV Housing status report (AGILE-CODE-STATUS.md) after checking every claim against a real source. Use when Mike types "update Agile status" or "give me a status update" about Agile, agilervhousing.com or the Agile SEO work.
---

# Agile status report

Run this only when Mike types "update Agile status" or "give me a status update" (about Agile). Never schedule it.

## The one rule that matters

Notes are claims, not proof. STATE.md, PROJECT-STATUS.md, COORDINATION.md, every session summary, rollover brief and earlier report are things to CHECK. Never copy a status from them into the report. On November 29 the report said the California guide was not started when a finished draft existed, because it repeated old notes. That must not happen again.

For every claim, look at a real source first, then write the line. Every line of the report ends in one of:
- `CHECKED: <what you looked at>, <date and time Eastern>`
- `NOT CHECKED: <why>`

If you could not look, say NOT CHECKED. Never guess, and never mark a line CHECKED because a note says so.

## Real sources, in order of trust

1. The live site, fetched as Googlebot:
   `curl -sS -A 'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)' <url>`
   - Sitemap: https://agilervhousing.com/sitemap.xml. Count the `<loc>` lines.
   - For every sitemap page: HTTP status, and whether the stylesheet named in the page's HTML (`/assets/*.css`) itself returns 200 and is the same file the homepage uses.
   - Build name: whatever build or asset name the homepage HTML carries.
2. Lovable project "Agile Live site", id e86e162d-4574-4193-90a6-343e423781c0, through the Lovable tools, read only: `get_project` (latest commit), `list_edits` (commit history), `list_drafts` (unmerged work), `list_messages` (what each request said and whether the reply says published), `grep_files` and `read_file` (what the code says now).
3. Files under /Users/mikewojciak/projects/ (real files, their dates and contents).
4. Session records: the Claude Code session list and each session's final message. These are claims. Use them to know what to check, then check it.

Compare the latest Lovable commit with what the live site serves. A commit that the live site does not show is "in Lovable, not published". Report it. Do not publish it.

## Read only

This skill never changes anything outside. No publishing, re-rendering, Search Console submissions, IndexNow, messages to anyone, ad accounts or payments. No Lovable `send_message`, `deploy_project`, `accept_draft` or `reject_draft`. Never edit, move, rename or delete AGILE-SEO-OPEN-ITEMS.md, and never touch another session's files.

The only files this skill writes:
1. AGILE-CODE-STATUS.md in the synced Drive folder "agile" (find it with `ls -d ~/Library/CloudStorage/GoogleDrive-*/My\ Drive/agile`). If that folder is missing, write to /Users/mikewojciak/projects/agile-site/AGILE-CODE-STATUS.md and say so in section 7.
2. A copy at /Users/mikewojciak/projects/agile-site/PROJECT-STATUS.md.
3. A dated copy at /Users/mikewojciak/projects/agile-site/status-history/AGILE-CODE-STATUS-YYYY-MM-DD-HHMM.md.

## Steps

1. Take a sha256 of AGILE-SEO-OPEN-ITEMS.md (same Drive folder) before reading anything else.
2. Read AGILE-SEO-OPEN-ITEMS.md, the previous AGILE-CODE-STATUS.md (to know when the last report was), STATE.md and PROJECT-STATUS.md. List every claim they make.
3. Check each claim against the real sources above.
4. Look on purpose for work that was handed over and never ran, or ran and never reported: compare the open items list, the session list and Lovable history. A session that ended on a question to Mike, a check a session says did not run, or a Lovable commit no session reported, all belong in section 4.
5. Write the report (format below), save the three files, then take the sha256 of AGILE-SEO-OPEN-ITEMS.md again. If it changed, say so at the top of section 7.

## Report format

Plain markdown, plain everyday words, full sentences, no jargon, no metaphors, and never the long dash or the medium dash character. Under 150 lines. Sections in this order:

1. "Updated:" with the date and time in Eastern time.
2. "Finished since the last report": each item with the date, the session that did it, and how it was checked.
3. "In progress or half done": each item, which session holds it, and exactly where it stopped. Include any change in Lovable that is not published.
4. "Prompts that were handed over and never ran, or ran and never reported".
5. "Open items list, the lines Code owns": for every line in AGILE-SEO-OPEN-ITEMS.md whose owner mentions Code, the real state today.
6. "Live site facts": live build name, latest Lovable commit, sitemap page count, and whether every sitemap page returns 200 and loads the current stylesheet when fetched as Googlebot.
7. "Could not check": everything not verified and why, plus anything that looks wrong in AGILE-SEO-OPEN-ITEMS.md (report it here, never fix it there).

Before saving, check: every line that is not a heading or blank contains CHECKED or NOT CHECKED, the file has no long or medium dash characters, and it is under 150 lines. Fix any failure before saving.
