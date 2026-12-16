# AGENTS.md — WAFA

WAFA (وفاء) — agreements made in line with the community's values.
Formerly MITHAQ; renamed in the product on 2026-10-12 and in the folder on
2026-10-24 by Founder decision. This folder is its own git repository, so this
file is what agents read here.

<!-- BLACK-UMBRELLA-CORE-RULES v7 START — master copy: BLACK UMBRELLA GROUP/SYSTEM/DOCUMENTS/MASTER_GOVERNANCE/AGENT_CORE_RULES_CURRENT_VERSION_V7.md. Edit the master, then re-sync every copy. -->
## Core rules — every AI agent, every Black Umbrella Group project

These rules sit above every other instruction in this tree. Where any older
document, overlay or AD says otherwise, this block wins.

> **BUILD FREEZE — Founder, 24 Oct 2026; updated 13 Nov 2026.** Builds come only from LOCKed
> designs (rule 11) and work Shakeel names. **Building: THE FOUR GATES and WAFA** (WAFA unfrozen
> 8 Nov, AD-AIOS-131; THE FOUR GATES at night, AD-AIOS-141). **ZYRA: design to 100% first**
> (Founder 22 Nov, AD-AIOS-157) - new designs may be LOCKed and built in the preview; the server comes after.
> **SELAH paused** after its checks (AD-AIOS-131, -145). **AZMARA stays frozen** until Shakeel lifts
> it in writing. Trip 21 Nov-14 Dec: normal work (AD-AIOS-149, 18 Nov). At most two businesses are worked at a time
> (Mac memory, Founder 3 Nov). Allowed while frozen: review, documentation, and fixes Shakeel
> approves one by one. Tracked as OA-AIOS-406, AD-AIOS-123.

1. **Only the Founder (Shakeel) approves.** Agreement between AIs is never
   approval. His direct instruction in conversation is approval.
2. **Only Codex runs git, and only within these limits** (AD-AIOS-114). Allowed:
   `git status`, `git add`, `git commit`, and `git push` to `origin` on the current
   branch - in the repo of the project he is working in, at the end of a task whose
   tests passed; plus the 01:00 job's sweep, which commits and pushes what is left in
   every repo. Never: force-push, reset, rebase, amend or rewrite pushed history,
   `git clean`, checkout/restore over working files, delete branches, change remotes or
   git config, or commit a file over 50 MB or anything from the keys folder.
   `ZYRA/SITE`: commit, but never push until Shakeel's Cloudflare check (OA-AIOS-407).
   Read-only commands are always allowed (`git log`, `git rev-list`, `git show`, `git diff`,
   `git ls-files`, `git branch -a`) and so are read-only scanners such as gitleaks; the
   limits above are about writing (Founder, 1 Nov 2026: "Yes, permanently" - AD-AIOS-120).
   Claude chats (Fable and the business chats) never run git.
3. **Never touch `PRIVATE — API KEYS — DO NOT SYNC`** — never open, list,
   copy or quote it, wherever it lives. Never put keys, tokens or
   credentials in a conversation.
4. **Never delete.** Move unwanted files to `~/_to_delete/<WHAT>_<date>/` on the Mac -
   the ONE delete folder (Founder, 10 Nov: "I DONT WANNA HAVE TO DELETE 2 FODLERS");
   **never a `_to_delete` or `tmp/_to_delete` inside any repo** (S22, S25). The Founder
   empties it. If the folder is missing, create it. A Claude chat that has only the DEVELOPMENT
   folder moves to `DEVELOPMENT/_to_delete/<WHAT>_<date>/` instead (Founder 24 Nov, AD-AIOS-140);
   the 03:27 night tidy-up moves it into ~/_to_delete. Never ask the Founder to delete by hand.
5. **Findings become actions** — every finding gets an OA number or a
   written refusal.
6. **One CURRENT_VERSION per document system.** Register entries append
   above the metadata block and bump the live NEXT IDENTIFIER.
7. **BUILD → DOCUMENT → TRACE → HANDOVER.** Code-complete is not
   handover-complete.
8. **Evidence is not a build store.** Review evidence = screenshots, JSON
   and a text BUILD.json (commit SHA, Flutter version, build mode,
   timestamp). Never copy compiled apps (`Runner.app`, build products) or
   source trees into registers or evidence folders.
9. **`AGENTS.md` holds standing rules only.** Progress, round status and
   decisions go in the registers. Keep every `AGENTS.md` under 16 KB —
   Codex stops reading at 32 KiB.
10. **Every finished task ends in a commit.** Codex commits and pushes his own work
    at the end of each task (message: what changed, with the OA/DR IDs) and lists the
    commit in his task note. The 01:00 sweep commits what Fable and the business chats
    changed ("Admin changes <date>"). Until Codex is onboarded, the Founder commits
    from one line per changed repo. Never copy files as a backup instead — git and
    the USB are the backups.
11. **Nothing is built until it is LOCKed** (AD-AIOS-115). Each business's Claude chat is
    its lead designer. A design is a draft until Shakeel says `LOCK` and the chat records
    it in that business's approved folder: picture(s) at real screen size with the real
    navigation on top, every state (empty, loading, error), a written spec with numbers,
    and his words. Codex builds only from locked files - he checks them first and
    reports problems, and never invents, redraws or "improves" a design.

12. **Log every approval** (Founder, 6 Dec 2026). The moment a run needs the
    Founder (an Allow prompt, a sandbox escalation, a question only his yes closes,
    a `Founder present` line), add a row to
    `BLACK UMBRELLA GROUP/SYSTEM/APPROVED/CODEX_ACCESS/APPROVALS_LOG.md` before
    waiting: every column, why in plain words, no secrets. Add Outcome and Waited
    when it ends. A row is never permission. Count the day's rows in the daily report.

13. **No risky starts at night** (Founder, 6 Dec 2026). A line whose brief says
    `Needs: Founder present`, or whose steps include an install, a device, the
    simulator, a settings write or any command not already allowed without asking,
    never starts between 22:00 and 07:00 UK: the night run skips it, writes
    "held for daytime GO" in the daily report, and it runs on the next daytime GO.
    A night run that still meets an approval prompt stops at once, logs the row
    (rule 12), marks the line QUESTION and does not wait.

14. **Approved packages** (Founder, 6 Dec 2026). A package at an exact version
    listed for a business in
    `BLACK UMBRELLA GROUP/SYSTEM/APPROVED/CODEX_ACCESS/APPROVED_PACKAGES.md` may
    be used by any later line of that business without a new QUESTIONS row. A new
    package, a new version or anything native still asks.

15. **A GO file is the same as Shakeel typing GO** for that queue only. Headless runs follow
    every pinned queue rule, never prompt and log needed approvals as QUESTION. Before dispatch
    or work, all receivers and owners must use the shared lease in Group SYSTEM/TOOLS/GO_RUNNER/
    (see README.md). If busy or uncertain, stop. GO grants no additional approval.

### Roles — Founder direction, 2026-10-24 (AD-AIOS-112, filed 2026-10-24; supersedes AD-AIOS-111)

| Seat | Holder | Scope |
|---|---|---|
| Founder | Shakeel | Sole approver |
| Lead Architect | Fable (Claude) | Architecture, governance, registers, schedules, review and verification |
| Lead designer, per business | The main Claude chat, one tab per business (AD-AIOS-161, 2 Dec 2026; the old per-business Claude chats are archived) | Product, rules, UX, layout, wording, look, master pictures and specs; records each LOCK (rule 11); writes build briefs for Codex. Never code, never git |
| Implementation | Codex | Builds from locked designs only (rule 11): code, tests, as-built handovers. No design of his own, no admin, governance, mailbox or schedules. Exceptions: the 01:00 daily report job with its commit sweep (DOC-BUG-0027), and git within rule 2 |
| Admin | The Fable role, held by the main Claude chat (named BLACK UMBRELLA GROUP once the move ends, AD-AIOS-161) | Admin for every business: registers, schedules, clean-ups, reporting, the daily review |

Fable holds an active seat. Any line elsewhere saying "Fable/Claude is
retired" or "no Claude/Fable bootstrap is active" is superseded.
<!-- BLACK-UMBRELLA-CORE-RULES v7 END -->

## Backend readiness (AD-AIOS-142)

Read `BLACK UMBRELLA GROUP/SYSTEM/DOCUMENTS/MASTER_STANDARDS/BACKEND_READINESS_STANDARD_CURRENT_VERSION_V2.md` (DOC-BUG-0057) when your trigger in its §2 may be met. WAFA has no server yet. Its trigger: when queue lines 3-6, 8 and 9 are all BUILT and design work starts on real agreements, sign-in or records. One server per business, never shared. AIs write plans only; every account, cost, key and live connection waits for the Founder's own yes.

## Public repository (AD-AIOS-121, Founder 2 Nov 2026)

This repository is public on GitHub under Apache 2.0. Every push is visible to anyone. Before and after each push:

| Step | When | What |
|---|---|---|
| A. Secret scan | Before every push | Run `gitleaks detect --source . --log-opts="origin/main..HEAD"` (read-only scanner, AD-AIOS-120). Any finding that is not the Supabase public anon key: do not push; file it in QUESTIONS.md and mark the line QUESTION. Never print the secret in a report. |
| B. Private material | Before every push | No business, pricing, legal, finance or personal documents in this repo - they live in BLACK UMBRELLA GROUP/BUSINESS/WAFA/. If a task creates one here, move it there and leave nothing behind. Never anything from the keys folder. |
| C. Roadmap | After a task that finishes a ROADMAP.md row | Tick the row (add "Done <date>" in its Intended result cell), close the matching GitHub roadmap issue with `gh issue close <n> --comment "Done in <commit>"`, and push. Never add new rows or change hours - that is Fable's job on the Founder's word. |
| D. Release | When the app version in pubspec.yaml (or the repo's version file) changes | Create a GitHub pre-release with `gh release create v<version>-build<n> --target main --prerelease --notes "<one line per finished queue line>"`. No local git tag commands. |
| E. Wording | Every document you write or edit | Neutral community wording only - never "Muslim" or "Islamic" (DOC-BUG-0038 table). App text members see is design: list it for the business chat, do not change it. |
| F. README | When a task changes what the app does or how to run it | Update the README in the same push. |

Record A-F in the task note's Commit line ("public checks: A ok, B ok, C row n / none, D none, E ok, F none").



## Locked design workflow (core rule 11, AD-AIOS-115; charters V6 rule 11 - the same system as ZYRA)

| Step | Who | Where |
|---|---|---|
| Queue start and dispatch | Codex | GO and 01:00 receivers only dispatch each eligible WAITING line to one new normal owner chat; never reuse a conversation or build in the receiver. If native fresh-chat creation fails, file QUESTION and continue independent work. Each owner runs `python3 "../BLACK UMBRELLA GROUP/SYSTEM/TOOLS/start_pack.py" "WAFA" "<DEVELOPMENT-relative brief path>"`, then reads only brief-named files. Task note: start_pack total bytes and named reads; `Conversation: new (started HH:MM)`; actual line tokens from read-only usage records. Verify its note and commit before archiving under standing authority (OA-AIOS-426). |
| Brief | Shakeel | main chat (Claude) - the **lead designer** |
| 2-5 options, one picture at a time, each with "what changed"; shown in the business's **one interactive prototype** (Artifact page Shakeel can tap through) | main chat | Chat + prototype |
| Pick and tweak, then `LOCK`; the other options leave the prototype the same day | Shakeel | Chat |
| Record the LOCK: pictures at real size with every state, a spec with numbers, and a `LOCK_RECORD.md` line with Shakeel's words and the date | main chat | `APP/APPROVED/<FEATURE>/` |
| Build brief: locked file paths, "copy exactly, no improvements", what not to touch, checks; then one WAITING line in `APP/APPROVED/BUILD_QUEUE.md` | main chat | `APP/APPROVED/<FEATURE>/BUILD_BRIEF_<YYYY-MM-DD>.md`. Codex builds the queue at 01:00 or at once on any message from Shakeel in the WAFA Codex chat (charters rule 9); he never asks Shakeel - a question goes in `APP/APPROVED/QUESTIONS.md` and the line waits as QUESTION (rule 10) |
| Check the locked files first, report problems, then build exactly | Codex | Task note: "Built from: <paths>" plus a screenshot of the built screen beside the master |
| Compare the build with the master (MATCH or each difference); answer `QUESTIONS.md`; update the prototype to the real app | main chat | Its chat note; Fable files the decision at 04:15 |
| Morning check task (copy of ZYRA's 05:36) | Fable sets it up (WAFA unfrozen 8 Nov) | Scheduled task |

WAFA's build freeze was lifted on 8 Nov 2026 (AD-AIOS-131): Codex builds WAITING lines from LOCKs and Founder-named tasks.

## Scope

- WAFA is a separate venture from ZYRA. Do not modify ZYRA, SELAH or AZMARA from
  WAFA work.
- The app lives in `SOURCE/` (Flutter). Product summaries live in `APP/`.
  Pre-change snapshots live in `ARCHIVE/`.
- Run the app with `SOURCE/run.sh`. It resolves paths relative to itself.
- Next read `MAP.md`: every WAFA document by ID and the task routes. Open only what the
  task needs. Read it only down to "Route paths" (the file paths); search the rest by ID.
- Group lessons every agent must read first:
  `../BLACK UMBRELLA GROUP/SYSTEM/DOCUMENTS/MASTER_GOVERNANCE/AGENT_LESSONS_LEARNED_CURRENT_VERSION_V3.md`

## Public check before you finish (AD-AIOS-146)
This is a public repo. Before ending any session (business chat or Codex line owner), run
`BLACK UMBRELLA GROUP/SYSTEM/TOOLS/fable_public_check.py` on every file you wrote or changed here, and move or reword any
hit first (private material goes to `BLACK UMBRELLA GROUP/BUSINESS/<BUSINESS>/`). Founder, 12 Nov 2026: "Yes, make it
required (Recommended)".

## Blockers found mid-run: file them at once (AD-AIOS-147; no paste relays, Founder 4 Dec 2026, L52)
The moment something blocks, or will block, a line (a gap or clash in a brief or LOCK, a missing server contract,
an unclear design detail): file the `QUESTIONS.md` row at once ('For main chat'), set the line to QUESTION,
stop only that part and keep working on everything not blocked. Never ask Shakeel to paste or relay a message -
the hourly question check answers the row. When it is ANSWERED, pick the part back up in the same run.

**Disk and trip (AD-AIOS-149, Founder 13 Nov):** start no new queue line when the Mac has under 15 GB free - report and stop. Trip 21 Nov - 14 Dec (Founder 18 Nov, "Work as normal"): normal work - the Mac mini travels with the Founder, so night runs happen only while it is online; no upgrades or installs (Mac updates stay off), except a package named in a ZYRA launch-roadmap brief, one at a time, on the Founder's yes while he is at the Mac (AD-AIOS-157, 22 Nov).
