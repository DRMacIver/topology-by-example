---
name: 'Countably compact GO-spaces are sequentially compact'
kind: implication
hypotheses: [go-space, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.sequentiallyCompact
cross_ids:
  pi-base: [T000488]
---
## Statement

Every countably compact GO-space is sequentially compact.

## Proof

Take a sequence and a point $x$ in the closure of each tail, which
exists by countable compactness. The subspace consisting of $x$ and
the sequence terms is a countable GO-space, so it has countable
tightness and [is first countable](go-space-countable-tightness-implies-first-countable.md).
Choose successively later terms from a decreasing neighbourhood base
at $x$ in this subspace. They form a subsequence converging to $x$.
$\blacksquare$
