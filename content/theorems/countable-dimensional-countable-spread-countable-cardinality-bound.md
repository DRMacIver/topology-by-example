---
name: Cardinality of countable-dimensional spaces of countable spread with a countable homeomorphism group
kind: implication
hypotheses: [countable-dimensional, countable-spread, countable-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SpreadDimension.dimensional_countable
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md) space of
[countable spread](../properties/countable-spread.md) with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

A transposition of two indistinguishable points is a homeomorphism.
Thus each class of indistinguishable points lies in a single orbit
and is countable.

Write $X$ as a countable union of zero-dimensional subspaces. Within
each, choose one representative of every class of indistinguishable
points. Distinguishability is unchanged on passage to a subspace.
A clopen set and its complement separate any two representatives in
the same piece. Thus each set of representatives is Hausdorff and
inherits countable spread.
The [Hausdorff bound](hausdorff-countable-spread-cardinality-bound.md)
therefore gives at most $2^{\mathfrak c}$ representatives altogether.
Since each represents at most countably many points, the same bound
holds for $X$. $\blacksquare$
