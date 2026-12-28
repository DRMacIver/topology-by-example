# Row-Resolution Awards Ledger

Each file `<ID>.yaml` records a pinned, immutable leaderboard credit for closing
logarithmic bits of the combinatorial bounds gap on `main` (see
`src/topology_by_example/scoring.py` and the live
[Combinatorial bounds](https://topologybyexample.com/problems/bounds.html) page).

## Scoring rules

- **Rate:** `3,000` points per effective bit closed across all tracked properties
  on `main`, where ZFC implications and ZFC witness constructions earn 100% credit,
  one-sided consistency results earn 50% credit, row equivalences earn full
  credit for collapsed rows, and one-way DAG edges (*A* → *B*) earn exact
  meta-`#SAT` fractional credit (~41.5% for a standalone edge).
- **Pending rows:** a non-T₀ row whose existence is proved equivalent to that of a
  T₀ row is resolved pending the T₀ row. It leaves the upper bounds as if it had
  been excluded (`pending_rows` in the snapshots, see
  [the definition](../../docs/rows-query-engine.md#pending-rows)). A witnessed row
  stays in both bounds. New transfer theorems that make more rows pending earn the
  usual rate. Introducing the count earned nothing: the first snapshot that has it
  also records `before_recount`, the same theory measured by the previous method.
  That closes the old interval, and the new measurement starts the next.
- **Stacks with open-problem bounties:** If a pull request both settles catalogued
  open problems (`data/open-problems/solutions/<ID>.yaml`) and narrows the global
  combinatorial bounds via `content/` and `lean/`, both awards stack cleanly.
- **New properties.** The public bounds cover the whole catalogue except the properties
  marked `counted: false` (`content/README.md`). Awards use
  the reviewed properties in [properties.yaml](../bounds-history/properties.yaml).
  A new property can help rule out or distinguish combinations of earlier
  properties immediately. Its own split earns nothing on admission. All later
  progress on the expanded set earns the usual rate, regardless of date.
- **Record low.** Each step earns the improvement below the best gap so far.
  An award sums those improvements across its interval and rounds down once.
  Splitting the interval cannot increase the payout. Removing results and
  restoring them earns nothing, even across an admission.
- **No overlaps:** two paying awards may not share a step of the snapshot
  history.
- **Baseline work:** Initial infrastructure and baseline checkpoints are
  recorded with `waived: true` and `points: 0`.
- **Immutability:** Once recorded, `points`, `waived`, `base_snapshot`,
  `head_snapshot`, `scope`, `delta_bits_mature`, and `delta_bits_cooldown` are pinned
  permanently; `tools/check_solution_points.py --base origin/main` rejects edits
  to existing records in CI, recomputes the points and bits of every new award
  from its snapshots, and rejects edits to snapshots already recorded.

## Admitting a property to scoring

Adding a property to the catalogue needs no scoring metadata. Until review,
the snapshot measures all consequences of the full theory on the previously
reviewed properties. The new property stays in the public counts.

To propose admission, include the Lean-checked defining implications in
`content/theorems/` and record the immediate consequences of the definition.
For an alias or a Boolean combination, include enough implications to determine
the new value from the old ones in **both directions**. A property with no
verified connection to the scoring set stays pending.

Append an entry to `admissions` in
[properties.yaml](../bounds-history/properties.yaml). Leave `initial` and
earlier entries untouched. The following illustrates the format using a
property already in the original set.

```yaml
admissions:
- property: dispersion-free
  defined: true
  theorems:
  - dispersion-free-implies-not-has-dispersion-point
  - not-has-dispersion-point-implies-dispersion-free
  review: Both directions express the negation of having a dispersion point.
```

Use `defined: true` for a Boolean combination of earlier properties. CI checks
by SAT that the listed implications cannot admit both values of the new
property for the same assignment of earlier values. Use `defined: false` for
a property with its own definition that can introduce a new distinction.
Both cases require a review note and at least one unconditional Lean implication
connecting the property to earlier entries. A reviewer checks the choice of
`defined` and looks for omitted immediate consequences. For the example above,
keep the property pending until both implications are in place.

After review, the next snapshot records the new IDs in `admitted` and measures
the **same theory twice**. The `before_admission` projection closes the old
interval. The expanded set starts the next interval. If the old gap was above
its record, the new gap must recover that shortfall before more points accrue.
For example, if the old projection goes from 5 to 4 bits and admission brings
the expanded gap to 4.7 bits, the award is 3,000 points. A subsequent drop
to 4.2 bits earns 1,500 more, even on the same day.

If one PR includes further results on the new property, capture the reviewed
baseline with all defining implications first. Capture the additional results
in a second snapshot in the same PR. One award can span both snapshots.
The PR boundaries and dates do not enter the calculation.

The `all` measurement always covers the full catalogue. When `pending` lists
properties awaiting review, `scored` stores the projected bounds used for
awards. Historical count changes without projections cannot be crossed by
an award. Use `scope: all` for awards. Other scopes are diagnostic.

## Dropping properties from the bounds

In December 2026 the owner dropped 39 properties from the bounds: large cardinality
thresholds, particular classes of spaces, and technical helpers. They stay in the
catalogue marked `counted: false`, and theorems about them still narrow the bounds
through what they imply for other properties.

The whole history was recomputed without them, so the chart follows the same
properties from the start. This was a one-off exception to the rule that recorded
snapshots never change (`tools/rewrite_bounds_history.py`). No award changed:

- [original-snapshots.yaml](../bounds-history/original-snapshots.yaml) keeps every
  measurement as first recorded, and is immutable.
- An interval that ends in that file is always judged by it, including one that has
  yet to be claimed.
- Later intervals use the recomputed history, so dropping the properties earns nothing.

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
   cd lean && lake exe cache get && lake build --wfail
   lake lint -- --no-build TopologyByExample.<Changed.Module>  # never the whole library
   cd ..
   uv run python -m topology_by_example.content check
   uv run python -m topology_by_example.catalogue
   ```
2. Capture a post-change exact-`#SAT` snapshot (Python 3.13 + `pyganak`) and
   compute the bit delta against the latest snapshot in
   `data/bounds-history/snapshots.yaml`:
   ```sh
   uv run --locked --no-dev --python 3.13 --with pyganak \
     python tools/scoring.py snapshot \
     --id 2026-12-18-my-pr --label "Short description of contribution" --append
   uv run tools/scoring.py diff --base <BASE-SNAP-ID> --head 2026-12-18-my-pr
   ```
   *(Note: `.github/workflows/bounds-snapshot.yml` also captures and pushes a fresh
   snapshot automatically whenever `content/**`, `data/bounds-history/properties.yaml`
   or `data/open-problems/solutions/**`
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
   delta_bits_mature: 0.42           # full credited gain from diff --json
   delta_bits_cooldown: 0.0          # legacy field, always zero
   points: 1260                      # use the points from diff before rounding the bits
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
   published timeline. If the batch admits a property, the tool reads
   `before_admission` at every affected checkpoint so all contributions
   are compared on the base's scoring set. The final measurement comes
   from the published head.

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
