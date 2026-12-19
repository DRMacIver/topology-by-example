---
name: Cardinality of R₁ spaces of countable spread with a countable dispersion set
kind: implication
hypotheses: [r1, countable-spread, has-countable-dispersion-set]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SpreadDimension.r1_dispersion
---
## Statement

Every [R₁](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) with
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Two indistinguishable points form a connected subspace. Each class
therefore has at most one point outside the countable dispersion set,
so each class is countable.

Choose a representative of each class. The resulting subspace is
Hausdorff by R₁ separation and inherits countable spread.
The [Hausdorff bound](hausdorff-countable-spread-cardinality-bound.md)
therefore gives at most $2^{\mathfrak c}$ representatives altogether.
Since each represents at most countably many points, the same bound
holds for $X$. $\blacksquare$
