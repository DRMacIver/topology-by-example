---
name: Cardinality of countable-dimensional spaces of countable spread with a torsion homeomorphism group
kind: implication
hypotheses: [countable-dimensional, countable-spread, torsion-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SpreadDimension.dimensional_torsion
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md) space of
[countable spread](../properties/countable-spread.md) with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

An infinite class of indistinguishable points would contain distinct
points $x_n$ indexed by $n\in\mathbb Z$. Sending $x_n$ to $x_{n+1}$
and fixing every other point would
preserve every open set and give a homeomorphism of infinite order.
Hence each class is finite.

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
