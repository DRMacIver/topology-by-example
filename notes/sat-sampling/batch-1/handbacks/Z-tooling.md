# Hand-back: parcel Z (random-row sampling as a supported tool)

## What was built

`python -m topology_by_example.sampling` (`src/topology_by_example/sampling.py`, templates in
`src/topology_by_example/sampling_briefs.py`), replacing the spike under `work/sat-sampling/`.
Subcommands: `sample`, `query`, `briefs`, `ingest`, `prune`, `progress`, as the brief describes.

- **Theory and excluded clauses.** The theory is built exactly as `frontier.Theory` builds it (a test
  checks agreement on synthetic content), plus ledger theorems with `zfc: true`. Excluded clauses:
  open problems' combinations, ledger `open` entries, and every ledger entry with `zfc: false`
  (theorem or space). CMSGen samples from both; `classify` separates `impossible` (theory) from
  `excluded` (only the excluded clauses rule it out).
- **Witnesses.** Content spaces (conditional recipes left out, as `frontier.closure` does), ledger ZFC
  spaces (`ledger:<id>`), and a construction closure, cached on disk
  (`work/sampling/cache/witnesses-<key>.pickle`, key = `sparse_studies.input_digest` of the content +
  sources of `content.py`, `frontier.py`, `recipe_validation.py` + closure options + `CLOSURE_VERSION`).
- **Ranking and strata.** Gap ratio `gap_spaces / (gap_spaces + min_support)`, then support (the spike's
  score). Theorem candidates have gap ratio at most `--gap-ratio` (default 0.05). Data gaps are
  aggregated by cell, per property. Transfer gaps are given per (root operator, unknown property). Theorem
  candidates are clustered greedily by the most common shared (k-1)-sub-combination.
- **Ledger.** `ingest` records `zfc` from the referee. `independent` becomes `open` with `zfc: false`. It
  dedups by entry id. `prune [--with-content]` follows the spike, plus an optional content check.
  Existing entries without `zfc` load as `zfc: true`: the spike already turned non-ZFC claims into `open`.
- **Briefs.** One per top cluster, generalised from `BRIEF.md` (a citation alone is not accepted,
  anything beyond ZFC is marked "independent", no result is called new), plus `CHECK.md` (the referee
  instructions).

## Design decisions

1. **Default closure: partners, not `frontier.closure`.** On the real content, one level of
   `frontier.closure` (8 jobs) ran for 230 s and stopped at its 20000-node cap. By then it had
   evaluated 660k of the roughly 5M depth-1 candidates (all pairs times 4 binary operators, plus 12
   unary operators). The default `--closure partners` instead applies every unary operator to every
   space, and every binary operator to a space and a partner, both orders unless the operator is
   symmetric. The default partners are one-point-space, two-point-indiscrete, sierpinski-space,
   discrete-naturals and rationals. It reuses frontier's evaluator (`_CandidateEvaluator`, `_apply`,
   `_Bits`, `Node`: private names, same package). Depth 1 gives 42k evaluations and 15413 new
   information states. `--closure full` (frontier.closure with `--depth`, `--max-nodes`, `--jobs`) and
   `--closure none` remain available.
2. **Constructed spaces are kept when their state is new, with no domination pruning.** A node dominated
   by its argument is exactly where a missing transfer theorem shows up, so pruning such nodes would hide
   transfer gaps. The enumeration itself uses only the maximal distinct rows over the kept properties:
   6794 rows on the real content.
3. **Conditional spaces are no longer witnesses.** The spike counted every content space, including the
   113 with conditional (non-ZFC) recipes, e.g. CH spaces. The tool leaves them out, consistent with the
   frontier and with the ZFC rule.
4. **Report size.** Only the first `--detail` (2000) combinations of each stratum keep their gap and
   transfer lists; the aggregates use every combination. `report.json` is about 70 MB for 20 rows (it
   was 500 MB with full detail).
5. **Variables in no clause** are not covered by CMSGen's model. They are drawn uniformly from the
   row's seed.
6. **Dependency.** `pycmsgen>=6.1.1` is in `pyproject.toml`, and `uv lock` updated `uv.lock`; CI runs
   `uv sync --locked`, so the lock change is needed. PyPI has only Windows wheels plus an sdist (a plain
   setuptools C++ extension, no cmake), so Linux CI builds it from source with the runner's g++. This
   was not tested on CI. The tests `importorskip("pycmsgen")`.

## Timings on the real content (20 rows, seed 1, max size 3)

The machine was heavily loaded by other agents (load average 30–100), so wall times are inflated.
CPU (user) times are the better guide.

| run | witnesses | combinations (theorem candidates) | user CPU | wall |
|---|---|---|---|---|
| `--closure none` | 813 recorded + 113 ledger | 334010 (38029) | 27 s | 107 s |
| partners, depth 1, cold cache | + 15413 constructed (closure 12.5 s unloaded, 53 s loaded) | 286335 (31862) | 61 s | 210 s |
| partners, depth 1, warm cache | same | same | 43 s | 90 s |

In an earlier run on a less loaded machine (before the report was slimmed down), the cold partners run
took 74 s wall: 12.5 s closure, 15.5 s sampling rows, the rest analysis and writing.

## Ledger witnesses the closure alone now gives

The 113 ledger witness entries (`kind: space`, all ZFC), checked against the content plus the
depth-1 partner closure, with no ledger:

- **Full recorded profile witnessed:** 14 of 113 (2 by recorded spaces alone). This is a strict test:
  the profile is the space's whole known row, often about 30 literals.
- **Target combinations:** these are the combinations of the spike's two reports (`pilot`,
  `round1-after`) that a ledger space witnesses and no recorded space does. 111 ledger spaces have
  such targets, 1093 distinct combinations in all. The closure alone witnesses **193** of them.
  - For **12** ledger spaces it witnesses every target.
  - For **33** it witnesses some.
  - For **66** it witnesses none.
  - So 45 of 111 spaces are at least partly replaced by a trivial construction, which matches the
    estimate of "about a third".

The rest mostly need transfer theorems that are not yet recorded. In this run's report the largest
transfer gaps are product, sum and wedge with toronto, strongly-zero-dimensional, locally-n-euclidean
and subparacompact. The list includes `product(X, one-point-space)`, i.e. a missing "X × 1 ≅ X"
transfer. That is parcel X-transfers' territory. The content has also changed since the spike, so the
baseline differs from the spike's.

## Checks run

- `uv run pytest tests/test_sampling.py -n 0`: 17 passed. The tests use synthetic content: samples are
  models of the clauses; a planted unwitnessed pair is found and a witnessed one is not; minimal
  combinations agree with brute force; a product witness from the closure suppresses a combination
  (both partner and full closure); transfer gaps and data gaps are reported; ledger theorem, space and
  open entries have their effects; `zfc: false` entries become excluded clauses; ingest and prune work;
  progress classification is right; clustering, briefs, the cache and the CLI work.
- `uvx ruff check` on the three files: clean. The project configures no ruff.
- No Lean builds and no full pytest run.

## Files touched

- `src/topology_by_example/sampling.py` (new)
- `src/topology_by_example/sampling_briefs.py` (new)
- `tests/test_sampling.py` (new)
- `pyproject.toml` (dependency `pycmsgen`)
- `uv.lock` (from `uv lock`, the consequence of the dependency; outside the parcel's list, needed for
  `uv sync --locked`)
- `docs/agents/tools.md` (section "Random-row sampling")
- `docs/agents/commands.md` (one line)
- `notes/sat-sampling/batch-1/handbacks/Z-tooling.md` (this file)

Outputs under `work/sampling/` (gitignored): `none-seed1/`, `partners-seed1/` (with `briefs/`),
`cache/`.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
