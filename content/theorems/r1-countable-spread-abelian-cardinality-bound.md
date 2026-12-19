---
name: Cardinality of R₁ spaces of countable spread with an abelian homeomorphism group
kind: implication
hypotheses: [r1, countable-spread, abelian-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SpreadDimension.r1_abelian
---
## Statement

Every [R₁](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Permuting indistinguishable points preserves every open set. Three
distinct points in one class would therefore admit two noncommuting
transpositions. Thus each class has at most two points.

Choose a representative of each class. The resulting subspace is
Hausdorff by R₁ separation and inherits countable spread.
The [Hausdorff bound](hausdorff-countable-spread-cardinality-bound.md)
therefore gives at most $2^{\mathfrak c}$ representatives altogether.
Since each represents at most countably many points, the same bound
holds for $X$. $\blacksquare$
