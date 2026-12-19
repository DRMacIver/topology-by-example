---
name: Cardinality of R₁ spaces of countable spread with no injective convergent sequence
kind: implication
hypotheses: [r1, countable-spread, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SpreadDimension.r1_sequence
---
## Statement

Every [R₁](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) with
[no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

An injective sequence chosen in an infinite class of indistinguishable
points would converge to each member of that class. Thus each class
is finite.

Choose a representative of each class. The resulting subspace is
Hausdorff by R₁ separation and inherits countable spread.
The [Hausdorff bound](hausdorff-countable-spread-cardinality-bound.md)
therefore gives at most $2^{\mathfrak c}$ representatives altogether.
Since each represents at most countably many points, the same bound
holds for $X$. $\blacksquare$
