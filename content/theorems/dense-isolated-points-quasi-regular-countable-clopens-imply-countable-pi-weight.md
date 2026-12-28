---
name: A countable π-base of clopen sets
kind: implication
hypotheses: [dense-isolated-points, quasi-regular, countably-many-clopen-sets]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.DenseIsolatedPoints.countablePiWeight
---
## Statement

A [quasi-regular](../properties/quasi-regular.md) space with
[dense isolated points](../properties/dense-isolated-points.md)
and [countably many clopen sets](../properties/countably-many-clopen-sets.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Every nonempty open set contains an open singleton. This singleton
is [closed by quasi-regularity](quasi-regular-clopen-singletons.md).
Thus the nonempty clopen sets form a countable $\pi$-base. $\blacksquare$
