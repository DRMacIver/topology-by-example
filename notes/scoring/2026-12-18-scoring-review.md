# Combinatorial-bounds scoring: loopholes fixed and where the cheap points are (2026-12-18)

A red-team pass over the row-award scoring (`src/topology_by_example/scoring.py`, `tools/scoring.py`,
`tools/check_solution_points.py`) after the switch to the 305-property `all` scope, measured on `main`
at `97226d180` (remaining gap 44.06 bits before PRs 947–948; lower bound 26.94 bits after them).

## Fixed on this branch

| Problem | Effect | Fix |
|---|---|---|
| Docs, FAQ and the agent prompt said 20,000 points per bit; the code pays 3,000 (recalibrated in `f5e39f970`) | contributors misled by 6.7× | prose now follows `POINTS_PER_BIT` (README example uses floor, as the code does) |
| CI never recomputed a row award's points or bits from its snapshots | any number could be pinned | `check_solution_points` recomputes both with `scoring.score_award_interval` |
| Two awards could claim the same stretch of snapshot history | double payment | overlapping paying intervals are rejected |
| Recorded snapshots could be edited or deleted in a PR | fabricated deltas | snapshots at the base are immutable; new ones are listed as not recomputed |
| `score_bounds_delta` clamps at zero and the diff measured from the base snapshot | remove a theorem or space (0 points), restore it (paid) | credit is measured from the record low at or before the base |
| No property has an `added_date`, and `scoring.py diff` never applied the cooldown or projection | adding a property was scored as if the property set were unchanged | an award interval that changes the tracked property count is refused |
| The sum-semilattice lower bound picks its columns greedily | recording values could *lower* it (filling `h-space` on every space: −0.165 bits; proving `rothberger` adds under sums: −0.257) | each snapshot records the columns kept by its best count (`semilattice_keep`); the next capture tries them again, so the bound is monotone snapshot to snapshot |

The two awards already on `main` (PRs 947 and 948) pass the new recomputation unchanged.

## Open for the owner

- **Add, then pin.** A new property adds up to one bit to the upper bound. That interval is now refused
  rather than paid, but the next interval pays in full for theorems that pin the property down. A property
  defined as a Boolean combination of existing ones (say `P :⇔ A ∧ B`) earns about one bit (3,000 points)
  for two trivial implications, and the 7-day cooldown only delays this. Possible rules: no credit for bits
  a property contributed at its addition, or for collapsing a property to one the theory already defines.
- **Algorithmic credit.** The lower bounds are computed by heuristics (greedy column choice, a fixed
  operator set). A PR that improves the bound computation moves the next snapshot with no new
  mathematics. Whether that pays is a policy question.
- **Snapshots computed on branches** are trusted. Requiring awards to cite snapshots captured by the
  `main` workflow (filed after merge) would remove the trust entirely.
- **Seeding.** The latest snapshot has no `semilattice_keep` yet, so the first capture after this change is
  not yet protected against a greedy regression; every later one is.

## Where legitimate cheap points are (measured)

Measured with `tools/bounds_gain.py` (added on this branch), which gives exact gains for proposed results.

- **Already harvested.** All 948 π-Base theorems are implied by our theory (all 251 π-Base properties are
  mapped). ep599's PRs took the best semilattice seeds: of 24 measured single-space completions with one or
  two missing values, the largest guaranteed gain is 0.06 bits (`closed-ordinal-c-plus`,
  `cardinality-less-than-2-to-c`), most are 0. Filling a whole sparse column gains at most about 0.1 bits.
- **New sum-transfer theorems give nothing now.** Proving any of 16 obviously additive properties
  (Tychonoff, Polish, Menger, Rothberger, the α_i, …) to be AND or OR under disjoint sums moves the
  lower bound by 0.000 bits, even when the new column is tried on top of the kept set. The lower bound is
  limited by its seed spaces, not its columns.
- **The upper bound (66 bits, against 27 for the lower) is where most of the gap is**, but the sampled ranking
  (`bounds_gain.py rank`) is dominated by false implications. Its top candidates
  (`alpha-4 → alpha-1`, `~aspherical → sigma-locally-compact`, …) fail in the literature or for simple
  sums like S² ⊕ ℚ; they are unwitnessed only because the separating spaces are not recorded. A true,
  missing implication between two loosely constrained properties is worth 0.1–0.4 bits (300–1,100 points).
  The least-constrained properties (`bounds_gain.py free`) are `countable-dimensional`,
  `homeomorphism-fixed-point-property`, `h-space`, the homeomorphism-group properties,
  `has-countable-dispersion-set`, `finitely-generated-homology`, `aspherical`, `euler-characteristic-zero`,
  `semiregular`, `dim-at-most-one`; `cardinality-aleph-one` is loose because its relation to `cardinality-c`
  is independent of ZFC.

A workable Haiku pipeline is therefore: `rank`/`free` produce candidate implications on the loose
properties; Haiku agents triage each (true with a reference or proof sketch, false with a counterexample,
unknown); a strong model checks the "true" ones; `bounds_gain.py implication` prices them exactly; Haiku
formalises the checked ones. The "false" answers are not wasted: their counterexamples are exactly the
missing recorded values that make the ranking noisy, though they earn nothing themselves.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
