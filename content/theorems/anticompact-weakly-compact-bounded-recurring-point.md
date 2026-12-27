---
name: 'A recurring point in a sequence of nonempty open sets'
kind: general
concerns:
  properties: [anticompact, weakly-compact-bounded]
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.point
---
## Statement

Let $X$ be [anticompact](../properties/anticompact.md) and
[weakly compact-bounded](../properties/weakly-compact-bounded.md).
For any sequence of nonempty open sets in $X$, some point belongs to
infinitely many terms.

## Proof

Choose a compact set meeting infinitely many terms. It is finite by
anticompactness. If each of its points belonged to only finitely many
terms, the set would meet only finitely many terms. $\blacksquare$
