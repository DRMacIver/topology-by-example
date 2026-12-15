# Parcel Z: random-row sampling as a supported tool

A tooling parcel. You may create and edit: `src/topology_by_example/sampling.py` (and helper modules
beside it named `sampling_*.py`), `tests/test_sampling.py`, `pyproject.toml` (dependency `pycmsgen`
only), and a section "Random-row sampling" in `docs/agents/tools.md` plus one line in
`docs/agents/commands.md`. Nothing else. No state-changing git commands; no Lean builds.

Read: `AGENTS.md`; `docs/agents/tools.md` (the frontier and enumeration sections);
`src/topology_by_example/frontier.py` (its module docstring, `Theory`, `closure`, `witness_rows`,
`Search`); the spike under `work/sat-sampling/` (`sample.py`, `ingest.py`, `prune.py`, `progress.py`,
`BRIEF.md`, `CHECK.md`) and `notes/sat-sampling/batch-1/research.md`.

## What the spike does, and what was learnt

Sample random models of the theory (Lean-status ZFC implications of `content/`, plus forbidden
clauses for open-problem combinations and for a ledger of provisional results) with CMSGen; for each
sampled row list its minimal unwitnessed sub-combinations of size 2 and 3; rank; hand clusters to
solver agents; a referee checks; checked claims go into a ledger (provisional theorems = clauses,
spaces = extra witnesses, open/independent = excluded clauses).

Lessons to build in:

1. **Witnesses must be the operator closure, not only recorded spaces.** About a third of the
   witnesses agents found were a recorded space combined with something trivial (product with the
   two-point indiscrete space, with the rationals, with a discrete space; closed/open extension; sum;
   wedge with the Sierpiński space; one-point compactification). Use `frontier.closure` /
   `witness_rows` (depth and node cap as options, cached on disk keyed by a content fingerprint) so
   that such combinations never reach an agent.
2. **Ranking.** Cross-group scoring was useless. What worked: rank by how strongly the data agrees
   with "impossible" — every literal well populated (`min_support`), and few or no spaces that have
   all but one literal with the last *unknown* (`gap_spaces`). Report the two strata separately:
   *theorem candidates* (low gap ratio, high support) and *data gaps* (a space with the remaining
   value unknown exists: list, per (property, space), how many sampled combinations deciding that one
   cell would witness — these are cheap cell-filling tasks, best grouped by property).
3. **Transfer gaps.** For a combination witnessed by no node, report the "nearest" closure nodes
   (all but one literal definite, the last unknown) grouped by the operator at the node's root and
   the unknown property: a frequent (operator, property) pair is a missing transfer theorem. This
   report is the main new automation asked for.
4. **Clustering.** Triples come in families sharing two literals; group them (greedy by most common
   pair, as in the spike's ad hoc script) and emit one cluster per family with its list of thirds.
5. **Like-for-like progress.** Re-evaluating a saved report against the current theory and ledger
   (witnessed / impossible / excluded / unresolved) is the only honest progress measure, since new
   clauses change which rows are sampled.
6. **Axioms.** A ledger entry carries `zfc: true|false`; non-ZFC witnesses and theorems are
   excluded clauses, never witnesses or theorems. Properties never seen both ways are dropped (list
   them in the report).

## Deliverable

`python -m topology_by_example.sampling` with subcommands (names are suggestions):

- `sample -n N --seed S -o DIR [--max-size 3] [--depth D] [--ledger FILE]`: `report.json` and
  `report.md` (per-row counts; theorem candidates; data gaps by cell; transfer gaps by (operator,
  property); clusters);
- `query LIT...` (as the spike's: consistency, witnesses, nearest spaces/constructions);
- `briefs DIR -o OUTDIR [--top K]`: one solver brief per cluster from a report, from a template
  kept in the module (generalise `work/sat-sampling/BRIEF.md`; briefs must tell solvers that a
  citation alone is not accepted, to mark anything beyond ZFC, and never to call a result new), and
  the referee instructions (`CHECK.md`);
- `ingest RESULT.md [--skip i...]` and `prune` (as the spike's, with the `zfc` rule), ledger path
  an option defaulting to `notes/sat-sampling/ledger.jsonl`;
- `progress REPORT_DIR...`.

Outputs default under `work/sampling/` (gitignored). Keep it fast: the spike samples 20 rows in
about 40 s; the closure is the expensive part, so cache it. Tests on synthetic content (see how
`tests/test_frontier.py` builds a small content) for: sampling returns models of the clauses; a
planted unwitnessed pair is found and a planted witnessed one is not; closure witnesses suppress a
combination a product witnesses; ledger theorem/space/open entries have the stated effects; `zfc:
false` entries are excluded clauses; progress classification. Run only your own tests
(`uv run pytest tests/test_sampling.py -n 0`) and `uv run ruff check` on your files if the project
uses ruff (see `pyproject.toml`).

Hand-back: `notes/sat-sampling/batch-1/handbacks/Z-tooling.md` (what was built, timings on the real
content for a 20-row sample with and without the closure, how many of round 1–2's 113 ledger
witness combinations the closure alone now witnesses, design decisions, every file touched); final
message a ten-line summary.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
