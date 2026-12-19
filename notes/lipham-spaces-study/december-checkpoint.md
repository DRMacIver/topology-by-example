# Lipham spaces, 19 December 2026

This checkpoint concerns the [nineteen-property study](study.yaml).
The [larger survey of pairs](vl-programme.md) has a different scope.
The inputs through `e9af0596c` include main through `6808a8a28`.

## Coverage

The ZFC projection leaves 668 candidates. The following four sets partition
them. Count a construction only once, even if several recipes work.

| Outcome | Profiles |
| --- | ---: |
| ZFC example | 75 |
| Further example in L | 71 |
| Excluded in L | 110 |
| Still undecided in this study | 412 |

The 75 include eleven additional sharp bouquets. The 71 include four
earlier CH examples, the Polish cone and rational sheets, 48 further
cone examples and 17 port products. The alternative metric port bouquet
over the first uncountable ordinal duplicates a ZFC profile.

All twelve locally connected profiles surviving in L have ZFC examples.
Two facts explain the last exclusions. A Baire example would yield a free
countably complete ultrafilter. An uncountable homogeneous Lindelöf
example would have disjoint dense sets under GCH, impossible here because
both sets would be connected. The compact and σ-compact arguments only
use ZFC, with the uncountability hypothesis needed for the latter.

## Proofs and checks

* For separable biconnected spaces the CH dispersion proof uses the
  boundaries of closures of open sets. A countable subcover by translates,
  or the action of a CDH point stabiliser, gives the needed connected sets
  after countable deletions. Hereditary Lindelöfness gives a separate
  route for perfectly normal spaces.
* The two category models retain a countable closed set of marks.
  For the port products we collapse the whole fibre over each mark.
  A sequence without a cluster point in the label space precludes a
  countable neighbourhood base there. This distinguishes the two choices
  of discrete summand in the Suslin double arrow examples.
* The original catalogue claims were checked against compiled modules.
  The study replay and a separate SAT check used the closure of
  `diamond`, `diamond-for-stationary-systems`, `gch`,
  `no-measurable-cardinals` and `vidnyanszky-coanalytic-induction`.
  All 110 conditional exclusions matched the unsatisfiable candidates
  under those assumptions, and none overlapped an example. Consistency
  in L is cited separately from the conditional Lean proofs.
* The sparse report previously omitted conditional clauses that mentioned
  an ambient property. Specialising those hypotheses recovers the missed
  exclusions, preserving their assumptions and theorem links.

To reproduce the last comparison, take the candidates from the sparse
manifest, assert the ambient hypotheses and each signed profile in
`frontier.Theory` under the above closure, and compare the inconsistent
profiles with `sparse_studies.conditional_refutations`. Subtract both
these profiles and the unconditional and applicable conditional examples.
The SHA-256 of the remaining 19-bit strings in study order, sorted
lexicographically with one LF after each, is
`1d1aeb1fe769267e1e66b06096820b34eca99fd9d13b87fe54fd33e02b050fb8`.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
