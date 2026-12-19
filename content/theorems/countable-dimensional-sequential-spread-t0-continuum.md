---
name: A continuum bound for countable-dimensional sequential $T_0$ spaces of countable spread
kind: implication
hypotheses: [sequential, countable-dimensional, countable-spread, t0]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.sequential_t0
lean_proof: "@TopologyByExample.SpreadDimension.sequential_t0 X t h1 h2 h3 h4"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[sequential](../properties/sequential.md) [$T_0$](../properties/t0.md)
space of [countable spread](../properties/countable-spread.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Write the space as a countable union of zero-dimensional subspaces.
In each one, distinct points can be separated by a clopen set and its
complement by the $T_0$ property and the clopen basis. The subspace
is therefore Hausdorff. It inherits countable spread and so has
[density at most the continuum](r1-countable-spread-implies-density-at-most-c.md).

The [bound for Hausdorff subspaces](sequential-hausdorff-subspace-continuum.md)
gives at most $\mathfrak c$ points in each of the subspaces. The
countable union has the same bound. $\blacksquare$
