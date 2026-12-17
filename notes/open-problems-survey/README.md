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

## Bounties and ratings

Every problem in `catalogue.json` carries a fixed `bounty` (in leaderboard points)
alongside independent `tier` (importance) and `difficulty` metadata used for browsing,
filtering, and `tools/pick_problem.py` biasing:

* **Importance (`tier`):** S reaches across areas, A is central to a subfield or study,
  B affects a family of results, and C concerns a specific example or boundary case. The
  old numeric `importance_score` remains available for compatibility with research tools.
  The catalogue order and the historical survey are snapshots.
* **Difficulty (`difficulty`):** Assess mathematical difficulty independently and document
  the evidence in `difficulty_reason` or `status_notes` (identify the available argument,
  the step that fails, or the partial results that leave a gap). An unsuccessful
  formalisation attempt alone says little about the mathematics. Omit `difficulty` when
  evidence is thin (`unknown` in the picker).

| Difficulty | Mathematical evidence | Historical calibration factor |
| --- | --- | --- |
| D1 | An identified result or example applies directly | ×¼ |
| D2 | A concrete route using established techniques remains to be checked | ×½ |
| D3 | A plausible approach has a genuine gap | ×1 |
| D4 | A specific obstruction defeats natural approaches | ×2 |
| D5 | Exceptional resistance despite sustained work or substantial partial results | ×4 |
| unknown | No assessment yet | ×1 |

The 2026-12-12 migration mapped the existing Moderate, Hard and Very hard estimates to
D2, D3 and D4. For instance, `uv run tools/pick_problem.py --difficulty D2,D3 --format json`
restricts the sample to those levels. The `accessible` bias uses difficulty alone.

## Leaderboard credit

Points come from two stacking tracks:

1. **Open-problem bounties (`data/open-problems/solutions/`):** each problem's `bounty`
   was initially calibrated from the legacy formula (20 for C, 60 for B, 180 for A, 540
   for S, multiplied by the difficulty factor above) and is now pinned per problem in
   `catalogue.json` rather than tied to `tier`/`difficulty`. Review bounties while a
   problem is open, separately from solution submissions; leave a solved problem's bounty
   and pinned awards alone, even when a short proof is found.
2. **Combinatorial bounds (`data/row-awards/`):** closing effective bits of the global
   upper/lower combinatorial bounds gap earns 20,000 points per bit (see
   `data/row-awards/README.md`).

The immutable `legacy_points` map records the original awards of all 1,545
solutions present at Git revision `fd5a72a89`. It is keyed by problem ID so
a backdated solution cannot enter that set. Do not add new solves to this map.
The regression test pins the entire mapping. Preserve existing awards in any
future revision of the scoring system.

---

This document was written by Antigravity (Google's AI model) and updated by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
