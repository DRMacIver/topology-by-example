# Halbeisen pipeline: runbook for the coordinator

How to take one chapter of Halbeisen's *Combinatorial Set Theory* from page images to a sorry-free Lean tree, and
then the whole book. The rules every agent follows are in [`DECISIONS.md`](DECISIONS.md); transcription format in
[`TRANSCRIPTION.md`](TRANSCRIPTION.md). Paths: `WT` = the repository worktree, `HB` = `WT/work/halbeisen`.
All commands below run from `HB`.

## 0. Ground rules for launching

- **Work-lists come from scripts.** Every launch's `args` is the JSON printed by `python3 scripts/hb_worklist.py
  <stage> …`; pass it to the Workflow tool verbatim as `args` (a JSON object, not a string), with
  `scriptPath: "<WT>/work/halbeisen/pipeline/workflows/<stage>.js"`. Done work is left out of the list, and every
  agent re-checks its own output before working, so relaunching after an interruption only does what is missing.
  To resume a run that was cut off mid-way, relaunch with `resumeFromRunId` (cached agents return instantly), or
  simply regenerate the work-list and launch fresh.
- **Compact work-lists.** The coordinator pastes the JSON into the tool call, so size matters: add `--compact`
  (minimal JSON, per-item arrays; shapes in `scripts/README.md`), and `-o FILE` to write it to a file and print a
  one-line summary. Every workflow accepts both shapes. `transcribe` also takes `--chapters 4-6` / `4,7,9`, e.g.
  `python3 scripts/hb_worklist.py transcribe --chapters 4-6 --compact`.
- **Launch only from a turn whose triggering message asks for that work** (the user's request, or a workflow /
  notification turn). The Workflow harness relays the most recent user message to the first workflow launched
  after it; in the Engelking run an unrelated side question hijacked 41% of a proof pass.
- **Models.** Every `agent()` call sets its model. Haiku: per-item work. Opus: the five gates (classification
  review, glossary review, statement review, triage, finisher/rewire review). No Sonnet.
- **Never more than ~900 agents per launch** (cap 1000). The per-stage maxima are in §4; split a launch by
  `--ids` or page ranges if a chapter is bigger than expected.
- **Copyright.** Transcriptions, items and glossary docs stay under `work/`. Nothing from them is pasted into
  prompts, commits, or tracked files.
- **Dry check after editing a workflow:** `node scripts/hb_wfcheck.mjs pipeline/workflows/<x>.js` (parse, pure
  `meta`, explicit models, no Node API), and with an args file `node scripts/hb_wfcheck.mjs <x>.js args.json
  [--fail-mode none|flags|unfaithful|erratum]` (mock run through the branches; prints the agent count per model and
  phase).

Infrastructure used (built by the infrastructure parcel): `pages/pNNN.{png,txt}`, `pages/hires/pNNN.png`,
`pages/page-map.tsv`, `build/` (scratch Lake project), `scripts/check.sh [--allow-sorry] FILE`,
`scripts/check_all.sh [--allow-sorry] [--base SHA]` (build + audit + axiom audit; last line `ALL CHECKS PASSED`),
`scripts/audit.py [--allow-sorry] [--base SHA]` (`AUDIT OK`), `scripts/AxiomAudit.lean`.

## 1. One chapter, step by step

Replace `N` by the chapter number. Each step lists what the coordinator checks in the workflow's return value and
the stop conditions. "Stop" means: do not start the next step; diagnose (rerun the failed part, fix the input,
or ask the owner if a decision of DECISIONS.md is in question).

### Step 1. Transcribe (`transcribe.js`, Haiku ×1–3 per page by mode)

```sh
python3 scripts/hb_worklist.py transcribe --chapter N      # {root, pages: [{page, printed, mode}]}
```
The mode is per chapter (`hb_common.transcribe_mode`, TRANSCRIPTION.md): **light** (1 agent: transcribe only) for
chapters 1, 2, 8, 13, 15–19; **full** (2 agents: transcribe, then a proofread that also checks decorations) for 3–7,
9–12, 14; **forcing** (3 agents: transcribe, proofread, decoration pass) for 20–29. `--mode` overrides it.
Launch `transcribe.js`. Check: `failed` is empty; `uncertain` lists only spots an agent could not read (with line
and the readings in doubt) — look at each against the image yourself and fix the transcription by hand, or
relaunch the page after deleting its transcription. Stop if more than 5% of pages failed. Done when the work-list
is empty (light: every page has `<!-- transcribed -->`; full/forcing: every page ends with
`<!-- decorations checked -->`). A light-mode chapter whose classification (step 2) finds in-scope items: rerun
`transcribe --pages <their pages> --mode full` (forcing for ⊩-heavy pages), then delete those chunks'
`items/chNN/chunkK*.json` and `items/chNN.review.json` and rerun step 2, so the items carry proofread text.

### Step 2. Segment and classify (`segment.js`, Haiku ×2 per chunk + 1 Opus)

```sh
python3 scripts/hb_worklist.py segment --chapter N         # {root, chapter, title, first, last, chunks, rr_first}
```
Launch `segment.js`. It writes `items/chNN/chunkK.json`, `chunkK.missing.json` and the Opus review
`items/chNN.review.json`. Then:
```sh
python3 scripts/hb_items.py merge --chapter N              # -> items/chNN.json; prints by_class and errors
python3 scripts/hb_deps.py --chapter N                     # refs: deferred deps, forward refs, cited deps
```
**Gate (Opus, inside the workflow): classification.** Check in the return value: `review.class_changes`,
`review.concerns`, `by_class_after`; every "SUSPECTED ERRATUM" decision_log entry (DECISIONS E1: at least two
readings written down; an item whose reading is unclear is `DEFERRED_ERRATUM` with an `erratum` record and no Lean
file; `hb_report.py errata` lists it for the owner). Check the merge
output: `errors` must be empty (ids, shared counter without gaps, Related Result numbers contiguous and continuing
the previous chapter). Check `hb_deps.py`: every `deferred_dep` of an in-scope item is either motivational or a
classification error (fix by editing `items/chNN.review.json` overrides and re-merging); `cited_suspect` items
(cited but with a proof) were already looked at by Opus — confirm. Stop if the merge reports errors you cannot fix
by an override, or if the in-scope share is wildly off the expectation of §4.

### Step 3. Glossary (`glossary.js`, 1 Haiku + 1 Opus; per part for a split glossary)

```sh
python3 scripts/hb_worklist.py glossary --chapter N        # {root, chapter, title, deps, def_ids, pages[, parts]}
python3 scripts/hb_glossary.py plan --chapter N            # split or not; the parts and their state
```
**Split glossary** (2026-12-05; more than 35 definition ids, DECISIONS F2; Chapter 3: 3 parts, pp. 46–53 / 54–65 / 67–90): the
work-list carries `parts`, and the one launch writes them **in order**, one Haiku writer and one Opus review per
part (2 agents per part), each part importing the earlier ones; parts marked `done` are skipped, and the run stops
at the first part whose review is `needs_coordinator` or does not build (`stopped_at`, `next` in the return value).
Check each part as below (`parts[k].review`, `parts[k].glossary.unproved_bridges`). When all parts are done:
```sh
python3 scripts/hb_glossary.py combine --chapter N   # glossary/chNN.md, chNN.dropped.json, status/glossary/chNN.json
python3 scripts/hb_wire.py                           # writes the umbrella Glossary/ChNN.lean importing the parts
scripts/check.sh <WT>/lean/Textbooks/Halbeisen/Glossary/ChNN.lean
python3 scripts/hb_overlap.py <WT>/lean/Textbooks/Halbeisen/Glossary/ChNN/*.lean
```
To redo one part: delete its `status/glossary/chNN.partK.review.json` (and `.json` and its Lean file for a full
rewrite), regenerate the work-list and relaunch; then re-check every later part with `check.sh` (they import it),
rerun `combine`. Chapter 3 launch sequence: `python3 scripts/hb_worklist.py glossary --chapter 3 --compact` (about 6 kB),
launch `glossary.js` with that JSON as `args`, then the four commands above with `N = 3`, `NN = 03`.
Chapter 3's agents also follow DECISIONS R16–R19 and `pipeline/ch03-levels.md` (the prompt says so).

**Single glossary** (35 ids or fewer): prerequisite: the glossaries in `deps` exist (chapter order, §3). Launch `glossary.js`. Then
`python3 scripts/hb_wire.py`, `scripts/check.sh <WT>/lean/Textbooks/Halbeisen/Glossary/ChNN.lean` and
`python3 scripts/hb_overlap.py <that file>`. Check that `glossary/chNN.dropped.json` exists and read it with
`review.dropped_conditions` (DECISIONS S7): every notion that leaves out a condition of the book's definition is
listed with a "restore" instruction, because the statements work-list embeds it in every translator and comparator
prompt of this and later chapters.
**Gate (Opus): glossary review.** Check: `ok` is true; `review.verdict` is `ok` or `fixed`; read
`review.changes` and `review.decision_log` (conventions adopted) and `glossary.unproved_bridges` (bridges left out:
acceptable, but each is a note for translators); `review.open_questions` — anything that is a convention for the
whole book goes to the owner or into DECISIONS.md §11 with a dated line. Stop on `needs_coordinator` or a glossary
that does not build. If the glossary agent reports new dependencies, extend `GLOSSARY_DEPS` in
`scripts/hb_common.py`.

### Step 4. Statements (`statements.js` mode items; 3–5 agents per item, about 3.6 on average)

```sh
python3 scripts/hb_worklist.py statements --chapter N      # {root, chapter, title, mode: items, glossary, dropped, sample_every, items}
```
The work-list warns if a glossary's `dropped.json` is missing (fix that first: step 3). Launch `statements.js`.
Return value: `failed`, `not_compiling`, `needs_coordinator` must be empty; `faithful_first_time` / `items` is the
translation quality (Engelking reached ~90%); `review_reasons` says why each reviewed item went to Opus;
`sampled_reviews` are the deterministic sample (DECISIONS S8) — if Opus corrected a sampled item, read the other
unflagged items of the chapter yourself or rerun them with `--sample-every 1 --ids …` and consider a lower
`--sample-every` for the next chapters.
**Glossary gaps.** `glossary_gaps_recurring` lists notions asked for by two or more items (each with the items and
how each handled it: `local_def`, `unfolded`, `missing`). For each: add the notion to the chapter glossary (relaunch
`glossary.js` after deleting `status/glossary/chNN.review.json`, giving the notion and items in the glossary
review — or edit the glossary by hand for a small notion, with `check.sh`; for a split glossary put the notion in
the last part, which imports all others: delete `status/glossary/chNN.partK.review.json` for that part, relaunch,
re-check later parts, rerun `hb_glossary.py combine`), then rerun the items with `--ids … --all`
so they use the glossary notion instead of their local copies (two local definitions of one notion would be two
different objects). `glossary_gaps_single` are one-off local definitions: no action unless a later chapter asks
for the same notion.
**Errata.** `suspected_errata` are items whose reviewer found the intended meaning unclear (DECISIONS E1): their
Lean file is deleted. Run `python3 scripts/hb_items.py merge --chapter N` (reclassifies them `DEFERRED_ERRATUM`)
and `python3 scripts/hb_report.py errata` (`reports/errata-for-owner.md`); tell the owner.
**Gate (Opus, inside the workflow): statement review** of every fixer change, every statement-changing flag,
every doubtful or non-compiling item, and the sample (S8). Then:
```sh
python3 scripts/hb_wire.py
python3 scripts/hb_dedupe.py --apply        # pre-freeze only: primes the later of two clashing names; DUPSTMT lines
                                            # (two items with the same statement) are only reported: decide by hand
python3 scripts/hb_overlap.py               # copyright: no comment/docstring copies >= 9 words of the book
scripts/check_all.sh --allow-sorry          # whole Halbeisen tree builds; only sorry warnings
python3 scripts/hb_log.py                   # DECISIONS-LOG.md
```

### Step 5. Related Results (`statements.js` mode related; 3–5 agents per RR)

```sh
python3 scripts/hb_worklist.py related --chapter N
```
Same checks as step 4. Related Results produce `def RelatedResult.… : Prop` only; no proof stage. Run it in the
same chapter pass (it needs the chapter glossary), before the freeze.

### Step 6. Statement freeze (coordinator)

```sh
python3 scripts/hb_overlap.py              # must print OVERLAP OK before the freeze commit
python3 scripts/hb_dedupe.py               # no DUPSTMT between items (DUPSTMT-GLOSSARY is informational)
python3 scripts/hb_freeze.py snapshot --chapter N
python3 scripts/hb_report.py status --chapter N
```
A hit of `hb_overlap.py` is reworded (by an agent or by hand) before the freeze; the output names only file, line
and run length.
Commit the chapter's Lean files (glossary, item files, umbrellas) to the working branch with explicit paths: this
is the freeze commit whose sha `scripts/audit.py <sha>` later compares against. The commit contains `sorry`
(proofs pending); it is a local checkpoint only: the chapter enters a pull request only when step 9 passes (PRs
are squash-merged, so no commit with `sorry` reaches `main`). Agents never commit.

### Step 7. Proofs (`proofs.js`, Haiku, up to 3 rounds per item)

```sh
python3 scripts/hb_worklist.py proofs --chapter N          # items whose file still has sorry
```
Launch `proofs.js`. Return value: `proved`, `proved_round1`, `open`, the five label lists. Then:
```sh
python3 scripts/audit.py --allow-sorry --base <freeze-sha>   # statements unchanged, no banned constructs
python3 scripts/hb_freeze.py diff --all   # the same check without git
scripts/check_all.sh --allow-sorry       # whole tree builds; sorry tolerated until step 9
python3 scripts/hb_report.py status --chapter N
```
Stop if the audit shows a changed or deleted statement (revert that file's statement from the freeze commit and
rerun the item), or if more than ~25% of items are labelled STATEMENT_SUSPECT (suggests a glossary error: go back
to the glossary review with the counterexamples).

### Step 8. Triage, retry, finish (`finisher.js`)

1. `hb_worklist.py finisher --mode triage --chapter N` → `finisher.js` (**gate: Opus triage** of every
   STATEMENT_SUSPECT and PROOF_GAP label; false alarms rerun with Haiku inside the same workflow). Corrected
   statements and errata come back as `decision_log`; after a statement correction run
   `python3 scripts/hb_freeze.py accept <file>` for that file (the change is logged, so the freeze moves).
2. Items labelled NEEDS_LATER_RESULT wait until that result is proved (possibly in a later chapter; keep a list in
   the chapter report). When their dependencies are proved: `--mode retry`.
3. `--mode retry` once for everything still open (dependencies may have been proved meanwhile).
4. `--mode finish --attempts 2` for what remains (**Opus finisher**, at most 2 attempts per item; the last attempt
   converts what is still unproved into `Halbeisen.Unproved.…` and lists dependents).
5. `--mode rewire` (the work-list finds files that use a converted theorem): Haiku adds the explicit hypothesis,
   **Opus reviews** each rewired statement. Then `hb_freeze.py accept` the rewired files.

Stop if the finisher converts more than ~10% of the chapter's theorems (that is a pipeline problem, not a
Haiku-capacity problem: look at the labels).

### Step 9. Close the chapter (coordinator)

```sh
python3 scripts/hb_wire.py --check && python3 scripts/hb_dedupe.py && python3 scripts/hb_overlap.py
scripts/check_all.sh --base <freeze-sha> # strict build, audit (no sorry, also not in comments), axiom audit, freeze diff
                                          # the freeze diff may show only the logged changes (DECISIONS-LOG.md)
python3 scripts/hb_log.py && python3 scripts/hb_report.py reports
```
Check: zero `sorry`, zero `axiom`, zero `native_decide` in the tree; the axiom audit shows only `propext`,
`Classical.choice`, `Quot.sound`; every changed statement in the audit appears in `DECISIONS-LOG.md`. Commit with
explicit paths, then (per AGENTS.md) open the pull request when the owner's instructions for this session say so.
Write a short chapter report (counts from `reports/summary.md`, errata from `reports/errata-for-owner.md`,
Unproved list, cost) under `HB/reports/`.

## 2. The pilot: Chapter 4

Chapter 4 (PDF 97–112, results 4.0–4.7, Related Results 0–11) is small, central (every later combinatorial chapter
uses its notions) and has the features to test: numbered and unnumbered results, examples with definite claims,
an in-scope/deferred mix, Related Results, a Mathlib-adjacent result (König's lemma in 4.2), geometry (4.3).

1. Transcribe Chapter 4 **and** the Chapter 3 notation pages the Basic glossary needs:
   `hb_worklist.py transcribe --pages 97-112,54-58,67-71,77-82`.
2. Segment Chapter 4 (3 chunks of 6 pages). Expected (from reading the chapter): numbered 4.0–4.7 in scope;
   unnumbered in-scope statements: the three worked example colourings (prime/Wieferich, a mod-3 homogeneous
   set, a mod-17 one using Dirichlet's theorem), the two colourings of products before Theorem 4.6, Ramsey's
   original theorem, the two failed generalisations for `[ω]^{<ω}` (parity colouring; "large" colouring), the
   AC-colouring of `[ω]^ω` without homogeneous set, "Ramsey property ⇒ doughnut property", "with AC some doughnut
   set is not Ramsey"; definitions: homogeneous, large, `[n, m]`, almost homogeneous, Ramsey property, doughnut,
   doughnut property, Wieferich prime; deferred: "Ramsey's original theorem needs some choice" (META), "no
   non-trivial choice is needed for the infinite branch" (CHOICE/META), the two "the axioms do not decide"
   remarks (META); `NO_FORMAL_CONTENT`: "we do not know which of the two sets is infinite". Related Results:
   in scope 0, 1, 2, 3, 4, 5, 6, 8, 9, 11; `RR_NO_FORMAL_CONTENT` 7 (open problem) and 10 (pointer).
   **Suspected erratum to watch:** the Notes ("Ramsey sets and doughnuts", PDF 107) assert sets with the Ramsey
   property but without the doughnut property exist, while PDF 106 shows (and it is immediate) that the Ramsey
   property implies the doughnut property. The pilot formalised the converse, which restated another item; the
   audit found a second plausible (hereditary) reading. Under the revised E1 it is `DEFERRED_ERRATUM` (see §2.6).
3. Glossary **Basic** (`hb_worklist.py glossary --basic`), then Chapter 4's glossary. Read both glossary docs
   yourself (they are short): this is the one place where the pilot should be inspected by eye — `[S]^n`,
   colourings, homogeneity, `[ω]^ω`, `⊆*`, the Ramsey and doughnut properties.
4. Statements (≈ 20 items) and Related Results (≈ 10), freeze, proofs, finisher, close, as in §1.
5. **Pilot review before going unattended** (coordinator, with an Opus check if wanted): agent counts and tokens
   per stage; `faithful_first_time`; how many fixer changes Opus reverted; proof rate per round; every label;
   whether the decoration pass caught the exponent losses the text layer has on this chapter's example
   colourings. Adjust prompts (record each change in the notebook and DECISIONS §11), re-dry-check the scripts,
   then run the rest unattended.

6. **Pilot outcome (2026-12-05).** Audit: 34 of 37 statements faithful, none false or vacuous; four fixes
   made the revisions of DECISIONS §11 (2026-12-05 post-pilot entry). Hand actions left over from the pilot:
   `glossary/ch04.dropped.json` and `glossary/basic.dropped.json` were back-filled; `4.S.ramsey_sets_not_doughnuts`
   must be reclassified `DEFERRED_ERRATUM` (an override in `items/ch04.review.json` with `class`, `class_reason`,
   `erratum`, then `hb_items.py merge --chapter 4`) and its Lean file removed (a logged change against the freeze);
   `4.S.mod3_colouring_example` needs `mod3H.Infinite` and `4.S.finite_colouring_no_infinite_homogeneous` the
   parity colouring (audit §2); the `hb_overlap.py` hits must be reworded.

## 3. The whole book

### Order

Glossaries depend on earlier ones (`GLOSSARY_DEPS` in `scripts/hb_common.py`), so chapters run in this order. All
chapters are transcribed and segmented (classification is the record of what is deferred); only in-scope items
go further.

| Phase | Chapters | Notes |
|---|---|---|
| Pilot | Basic glossary, 4 | §2 |
| A | 3 | cardinal and ordinal arithmetic in scope; axioms, models of ZF, consistency deferred |
| B | 9, 10, 11, 12 | cardinal characteristics, Ellentuck topology, happy families and ultrafilters, dual Ramsey; the core of the ZFC content |
| C | 14, 20 | posets, MA as a hypothesis, Suslin trees/lines |
| D | 7 | paradoxical decompositions (independent; heavy geometry, expect finisher work) |
| E | 5, 6 | ZF-only chapters: mostly `DEFERRED_CHOICE`, a minority in scope (number theory, CNF, finite cases) |
| F | 21–29 | forcing chapters: poset definitions and tree combinatorics in scope, everything about extensions deferred |
| G | 1, 2, 8, 13, 15, 16, 17, 18, 19 | transcribe (light mode) and classify only, unless the classification finds in-scope items (then upgrade their pages, step 1, and run steps 3–9 for those) |

Transcription can run ahead of the order (it has no dependencies): batch it by chapter, at most ~300 pages per
launch in forcing mode (3 agents per page), ~450 in full mode, ~900 in light mode.

### Related Results

Related Results are segmented with their chapter (they sit at its end and their numbers continue the previous
chapter's, which the merge checks) and translated in step 5 of the same chapter pass, with the chapter glossary.
There are 207 (0–206); per chapter: 4: 0–11, 5: 12–22, 6: 23–46, 7: 47–49, 8: 50–60, 9: 61–73, 10: 74–78,
11: 79–92, 12: 93–106, 14: 107–111, 15: 112–117, 16: 118–124, 17: 125–132, 18: 133–139, 19: 140–142, 20: 143–144,
21: 145–150, 22: 151–161, 23: 162–167, 24: 168–171, 25: 172–179, 26: 180–193, 27: 194–204, 28: 205–206 (counted
from the text layer; chapters 1–3, 13 and 29 have none). Many in the forcing chapters are consistency results
(`RR_DEFERRED_META`).

## 4. Expected sizes and agent counts per launch

Numbered results per chapter are from the text layer (a lower bound); unnumbered statements and definitions are
estimated at about twice the numbered results in the combinatorial chapters. "Statements" counts 3 Haiku per item
plus a fixer and an Opus review where S8 sends it (≤ 5 per item; about 3.6 expected: fixer ~15%, Opus ~45% of items,
~60% of Related Results). "Transcribe" is by mode (light 1, full 2, forcing 3 agents per page; 2026-12-05).

**Cost per agent (pilot measurement).** Every agent starts with ~57k tokens of context before it reads anything
(harness prompt, CLAUDE.md/AGENTS.md, tool schemas), so the number of agents and turns dominates. Pilot
transcription: ~75k final context per agent, 3 agents per page (~227k per page; 7.3M for 32 pages), 4–4.6 turns
each. Expected after the 2026-12-05 changes (one image, no page-map read, reads batched into one turn, 3 turns):
~70k per agent, so ~70k per page (light), ~140k (full), ~210k (forcing); the whole book ≈ 86M instead of ≈ 140M.
Statements: ~350k per item (translate ~107k, back-translate ~117k, compare ~75k, plus fixer/Opus where triggered),
with Opus reviews down from ~95% to ~50% of items.

| Ch | PDF pages | numbered | RR | expected in scope | transcribe | segment | statements (≤) | proofs (≤) |
|---|---|---|---|---|---|---|---|---|
| 1 | 7 | 0 | – | none | 7 (light) | 5 | – | – |
| 2 | 18 | ~9 | – | none (logic, meta) | 18 (light) | 7 | – | – |
| 3 | 53 | ~27 | – | ~40% | 106 | 19 | 250 | 150 |
| 4 | 16 | 8 | 12 | ~90% | 32 (done) | 7 | 100 + 60 RR | 60 |
| 5 | 32 | ~25 | 11 | ~25% | 64 | 13 | 120 | 75 |
| 6 | 42 | ~18 | 24 | ~15% | 84 | 15 | 100 | 50 |
| 7 | 14 | 0 (prose) | 3 | ~80% | 28 | 7 | 60 | 40 |
| 8 | 34 | ~30 | 11 | ~5% | 34 (light) | 13 | 30 | 15 |
| 9 | 26 | ~19 | 13 | ~90% | 52 | 11 | 250 | 150 |
| 10 | 13 | ~9 | 5 | ~90% | 26 | 7 | 150 | 90 |
| 11 | 38 | ~29 | 14 | ~85% | 76 | 15 | 400 | 240 |
| 12 | 25 | ~6 | 14 | ~80% | 50 | 11 | 200 | 120 |
| 13 | 3 | 0 | – | none | 3 (light) | 3 | – | – |
| 14 | 16 | ~10 | 5 | ~85% | 32 | 7 | 150 | 90 |
| 15–19 | 103 | ~40 | 29 | ~10% | 103 (light, 1 launch) | 41 | 100 | 60 |
| 20 | 14 | ~9 | 2 | ~50% | 42 (forcing) | 7 | 80 | 50 |
| 21–28 | 125 | ~90 | 62 | ~25% | 375 (forcing, 2 launches) | ~50 | ~100 per chapter | ~60 per chapter |
| 29 | 21 | ~12 | – | ~40% | 63 (forcing) | 9 | 80 | 50 |

Glossary: 2 agents per chapter (per part for a split glossary: Chapter 3 has 3 parts, 6 agents). Finisher: triage + retry + finish + rewire, typically < 40 agents per chapter
(the Opus finisher was needed for a handful of items per book in the Engelking run). No single launch in this plan
exceeds ~400 agents; if a chapter's statement work-list is larger than 150 items, split it with `--ids`.

## 5. Stop conditions (any stage)

- A workflow returns `failed` items: rerun them (relaunch; done work is skipped). Twice failed: inspect the agent's
  transcript (journal in the run directory) before a third try.
- A DECISIONS.md convention is in question (a reviewer returns `needs_coordinator`, or the same open question
  recurs): stop that chapter, settle the convention (owner if it changes scope), record it in DECISIONS §11, and
  rerun the affected stage with `--all --ids …`.
- `check_all.sh` fails on a file no running agent owns: fix before launching anything that imports it
  (`check.sh` exit 3, "IMPORT-FAIL", means an upstream file is broken).
- `audit.py` reports an unlogged statement change, or any banned construct: stop and revert that change.
- Never launch two workflows that write the same chapter's files at the same time (one writer per file). Different
  chapters may run concurrently once their glossaries exist.

---

## 6. Consolidation (added after the run)

This section was added after the run described above. The per-item layout suits the pipeline but builds slowly,
because every file pays the fixed cost of loading its imports. Once everything else is done, and while the
per-item build output still exists, merge the library into per-chapter modules with
`tools/consolidate_textbook.py`, keeping the glossary chapters unmerged, and accept the result only if a strict
build is clean, the declaration dump is byte-identical before and after, and the axiom audit is unchanged
(`tools/textbook_pipeline/checks/`). For Halbeisen this took 634 files to 68 and the strict build from about 15
minutes to 103 seconds.

---

This runbook was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
