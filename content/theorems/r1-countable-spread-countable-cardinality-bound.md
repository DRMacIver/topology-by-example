---
name: Cardinality of R₁ spaces of countable spread with a countable homeomorphism group
kind: implication
hypotheses: [r1, countable-spread, countable-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SpreadDimension.r1_countable
---
## Statement

Every [R₁](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

A transposition of two indistinguishable points is a homeomorphism.
Thus each class of indistinguishable points lies in a single orbit
and is countable.

Choose a representative of each class. The resulting subspace is
Hausdorff by R₁ separation and inherits countable spread.
The [Hausdorff bound](hausdorff-countable-spread-cardinality-bound.md)
therefore gives at most $2^{\mathfrak c}$ representatives altogether.
Since each represents at most countably many points, the same bound
holds for $X$. $\blacksquare$
