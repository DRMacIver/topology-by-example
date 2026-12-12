# Open Problems in Pure Topology — Literature Survey & Formalized Frontier

This directory holds the bibliographic inventory and the open-problems catalogue.

## Key Files

* [`catalogue.json`](catalogue.json) — Live catalogue of problems with Lean statements,
  extended via `tools/expand_open_problems.py`. Its summary counts include solved problems.
* [`RANKED_OPEN_PROBLEMS.md`](RANKED_OPEN_PROBLEMS.md) — Human-readable snapshot of the initial
  4,874-problem literature survey covering scope, logical classification (`Type A (ZFC)`,
  `Type B (Conditional)`, `Type C (Consistency)`), the 187-source reference coverage ledger,
  domain and module summaries, shared definitions in `Definitions.lean` and `DefinitionsExt.lean`,
  and Tier S flagship profiles.
* [`acquired-books.json`](acquired-books.json) and
  [`tier3-acquired-references.json`](tier3-acquired-references.json) — Tracked bibliographic
  metadata (without local filenames) for the reference volumes and living serials acquired for
  this survey.

## Rating an open problem

Choose an importance tier by asking what else a resolution would settle or change.
S reaches across areas, A is central to a subfield or study, B affects a family of
results and C concerns a specific example or boundary case. The old numeric
`importance_score` remains available for compatibility with research tools.
The catalogue order and the historical survey are snapshots.

Assess mathematical difficulty independently. Include a short `difficulty_reason`
or document the evidence in `status_notes`. Identify the available argument,
the step that fails or the partial results that leave a gap. An unsuccessful
formalisation attempt alone says little about the mathematics. Omit `difficulty`
when evidence is thin. This gives the explicit value `unknown` in the picker.

| Difficulty | Mathematical evidence | Award |
| --- | --- | --- |
| D1 | An identified result or example applies directly | ×¼ |
| D2 | A concrete route using established techniques remains to be checked | ×½ |
| D3 | A plausible approach has a genuine gap | ×1 |
| D4 | A specific obstruction defeats natural approaches | ×2 |
| D5 | Exceptional resistance despite sustained work or substantial partial results | ×4 |
| unknown | No assessment yet | ×1 |

The 2026-12-12 migration mapped the existing Moderate, Hard and Very hard
estimates to D2, D3 and D4. Their explanations remain in the status notes.
For instance, `uv run tools/pick_problem.py --difficulty D2,D3 --format json`
restricts the sample to those levels. The accessible bias uses difficulty alone.
Use an explicit filter when an unrated pick would be unwelcome.

## Leaderboard credit

The base award is 20 for C, 60 for B, 180 for A and 540 for S. Multiply by
the difficulty factor above. Both leaderboards use the same per-problem award.
Review ratings while a problem is open, separately from solution submissions.
Leave a solved problem’s ratings alone, even when a short proof is found.

The immutable `legacy_points` map records the original awards of all 1,545
solutions present at Git revision `fd5a72a89`. It is keyed by problem ID so
a backdated solution cannot enter that set. Do not add new solves to this map.
The regression test pins the entire mapping. Preserve existing awards in any
future revision of the scoring system.

---

This document was written by Antigravity (Google's AI model) and updated by Codex
(OpenAI's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
