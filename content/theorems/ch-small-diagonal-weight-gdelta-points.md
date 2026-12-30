---
name: Small diagonals and weight at most continuum under CH
kind: implication
hypotheses: [t1, weight-at-most-c, small-diagonal]
conclusion: gdelta-points
axioms: [ch]
status: lean
lean: TopologyByExample.Independence.gdelta_of_ch
---
## Statement

Under the [continuum hypothesis](../axioms/ch.md), a
[$T_1$](../properties/t1.md) space of
[weight at most continuum](../properties/weight-at-most-c.md) with a
[small diagonal](../properties/small-diagonal.md) has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

At each point the members of the basis containing that point give a
local base of size at most $\mathfrak c=\aleph_1$.
Apply the [local base criterion](small-diagonal-local-base-aleph-one.md). $\blacksquare$
