---
name: Cardinality of countable-dimensional spaces of countable spread with a countable dispersion set
kind: implication
hypotheses: [countable-dimensional, countable-spread, has-countable-dispersion-set]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SpreadDimension.dimensional_dispersion
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md) space of
[countable spread](../properties/countable-spread.md) with
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Two indistinguishable points form a connected subspace. Each class
therefore has at most one point outside the countable dispersion set,
so each class is countable.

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
