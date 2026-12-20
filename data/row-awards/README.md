# Row-Resolution Awards Ledger

Each file `<ID>.yaml` records a pinned, immutable leaderboard credit for closing
logarithmic bits of the combinatorial bounds gap on `main` (see
`src/topology_by_example/scoring.py` and the live
[Combinatorial bounds](https://topologybyexample.com/problems/bounds.html) page).

## Scoring rules

- **Rate:** `3,000` points per effective bit closed across all tracked properties
  on `main`, where ZFC implications and ZFC witness constructions earn 100% credit,
  one-sided consistency results earn 50% credit, SCC row equivalences earn full
  credit for collapsed rows, and one-way DAG edges (*A* → *B*) earn exact
  meta-`#SAT` fractional credit (~41.5% for a standalone edge).
- **Stacks with open-problem bounties:** If a pull request both settles catalogued
  open problems (`data/open-problems/solutions/<ID>.yaml`) and narrows the global
  combinatorial bounds via `content/` and `lean/`, both awards stack cleanly.
- **New-property cooldown (7 days):** A pull request that introduces a new
  property earns `0` points on rows split by the new property (it still earns
  100% credit for spillover resolutions projected onto pre-existing properties).
  For the first 7 days after a property's `added_date`, extra bits attributable
  to that property are linearly damped by `age_days / 7`.
- **Record low:** credit is measured from the smallest remaining gap recorded at
  or before `base_snapshot` (among snapshots tracking the same number of
  properties), so removing content and restoring it earns nothing.
- **One property set per award:** an award's interval may not add or remove a
  tracked property (snapshots store only counts, so the projection and cooldown
  above cannot be applied to it); score the intervals either side separately.
- **No overlaps:** two paying awards may not share a step of the snapshot
  history.
- **Baseline work:** Initial infrastructure and baseline checkpoints are
  recorded with `waived: true` and `points: 0`.
- **Immutability:** Once recorded, `points`, `waived`, `base_snapshot`,
  `head_snapshot`, `delta_bits_mature`, and `delta_bits_cooldown` are pinned
  permanently; `tools/check_solution_points.py --base origin/main` rejects edits
  to existing records in CI, recomputes the points and bits of every new award
  from its snapshots, and rejects edits to snapshots already recorded.

## How to claim a row award

The automated snapshots measure progress. Only an award file credits a contributor.
`uv run tools/scoring.py check` reports unclaimed steps worth at least one point
since the first paying global award. Review the changes between the two snapshot
commits before assigning credit. A merge can combine several contributors' work,
and an incoming branch snapshot may predate the main snapshot that precedes it
in the ledger. Do not infer authorship from the merge commit or add overlapping
awards. A warning leaves the snapshot workflow free to publish the measurement.

1. Formalize your new implications, space profiles, operator transfer theorems,
   or row-equivalence reductions in `lean/TopologyByExample/` and wire them into
   `content/`, verifying locally:
   ```sh
   cd lean && lake exe cache get && lake build --wfail && lake lint
   cd ..
   uv run python -m topology_by_example.content check
   uv run python -m topology_by_example.catalogue
   ```
2. Capture a post-change exact-`#SAT` snapshot (Python 3.13 + `pyganak`) and
   compute the bit delta against the latest snapshot in
   `data/bounds-history/snapshots.yaml`:
   ```sh
   PYTHONPATH=src uv run --no-project --python 3.13 \
     --with pyganak --with python-sat --with pyyaml --with jinja2 --with markdown --with latex2mathml \
     python tools/scoring.py snapshot \
     --id 2026-12-18-my-pr --label "Short description of contribution" --append
   uv run tools/scoring.py diff --base <BASE-SNAP-ID> --head 2026-12-18-my-pr
   ```
   *(Note: `.github/workflows/bounds-snapshot.yml` also captures and pushes a fresh
   snapshot automatically whenever `content/**` or `data/open-problems/solutions/**`
   changes on `main`, so you can also compute a row award between two snapshots
   already recorded in `data/bounds-history/snapshots.yaml`.)*
3. Add a per-PR YAML file `data/row-awards/<ID>.yaml` (stem matching `id`):
   ```yaml
   id: 2026-12-18-my-pr
   date: "2026-12-18"
   contributor: "Your Name"
   github: "your-handle"             # optional
   agent: "Claude Code"              # optional harness (or "Human only")
   model: "Claude Opus"              # plain model name(s), alphabetical, " / "-separated
   scope: all
   base_snapshot: <BASE-SNAP-ID>
   head_snapshot: 2026-12-18-my-pr
   delta_bits_mature: 0.42
   delta_bits_cooldown: 0.0
   points: 1260                      # floor(3000 * (delta_bits_mature + delta_bits_cooldown))
   waived: false                     # set true (with points: 0) to waive leaderboard credit
   commit: abcdef123                 # optional short commit SHA
   pr: 123                           # optional pull request number
   notes: "Brief summary of the Lean theorems, spaces, or operator transfers added."
   ```
4. Validate before opening your PR:
   ```sh
   uv run tools/scoring.py check
   uv run tools/check_solution_points.py --base origin/main
   ```

## Sharing one interval between contributors

A batch earns exactly the same total as the single change from its published
base to its published head. Credit each PR for the additional progress it
makes, in opening order. At each step take the earliest opened PR whose
prerequisites have already been included. Break ties by PR number. A result
that requires two contributions counts when the second becomes available.

Keep the best gap so far, starting at the record used by `scoring.py diff`.
At each measurement, multiply the cumulative gain by the rate, round down
and subtract points already allocated. A regression and recovery earn
nothing. Cap the cumulative gain at the published interval's gain. For
example, if two successive improvements are each worth 1.6 points, the
first earns 1 point and the second earns 2, preserving the total of 3.

1. Save the reviewed PR list for this interval as JSON or YAML. Include
   `number`, GitHub's UTC `createdAt`, `contributor` and the usual credit
   fields. The tool also reads `author.login` and `author.name` from
   `gh pr list --json number,createdAt,author,headRefOid`. Check human names
   and fill in blank ones. Use fetched `headRefOid` values to detect stacked
   PRs. Add any other prerequisites within the batch to `depends_on` as a
   list of PR numbers. Exclude changes already credited at the base and
   changes with no inputs to the global count. Review the actual inputs,
   especially when one snapshot was measured on another branch.
2. Run `uv run tools/attribute_bounds.py work/prs.json --plan`. Keep the
   cumulative tree at each marked boundary. Consecutive work with identical
   credit can share a measurement. Measure additional intermediate steps
   if an improvement could be lost inside a group. Always include everything
   earlier in the order, including conflict resolutions.
3. At each boundary run the exact counter on that cumulative tree with the
   same scoring properties and preceding published history. For example,
   after PR 12 use the following command. Keep these measurements off the
   published timeline. The final measurement comes from the published head.

   ```sh
   uv run --locked --no-dev --python 3.13 --with pyganak python tools/scoring.py snapshot \
     --id after-12 --no-studies >work/after-12.json
   ```

4. After the head is published, generate one file for the adjacent snapshot
   pair. Supply one `--after` per intermediate measurement. Review the output
   before placing it in `data/row-awards/` and run both ledger checks above.

   ```sh
   uv run tools/attribute_bounds.py work/prs.json --base BASE --head HEAD \
     --after 12=work/after-12.json --id shared-example \
     --notes "Describe the counted changes and how to reproduce each checkpoint." \
     >work/shared-example.yaml
   ```

The file's `steps` preserve the order, dependencies, credit and integer
bounds. A `points` entry pays the group ending at that step. CI checks
the order, recomputes every share from the supplied counts and the
published endpoints, and rejects overlapping or modified awards.
Reviewers verify the PR metadata and the provenance of intermediate
counts, just as for new snapshots.
