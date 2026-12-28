---
name: Large closed discrete subsets of submaximal spaces
kind: general
concerns:
  properties: [submaximal, countable-extent, countable-spread]
status: lean
lean: TopologyByExample.SubmaximalSpace.discrete_image
---
## Statement

In a [submaximal](../properties/submaximal.md) space $X$, every
infinite set of nonisolated points contains a subset of the same
cardinality that is closed and discrete in $X$.

## Proof

A set of empty interior is closed and discrete, since the complement
of each of its subsets is dense and therefore open.

Let $V$ be an infinite set of nonisolated points and put $\kappa=|V|$.
Partition $V$ into $\kappa$ disjoint sets each of size $\kappa$.
If one has empty interior, take that set. Otherwise choose a point
from the interior of each set. The chosen points form a discrete
set. Its interior must be empty, since any chosen point in that
interior would be isolated in $X$. $\blacksquare$
