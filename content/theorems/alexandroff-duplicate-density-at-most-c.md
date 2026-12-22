---
name: Density at most continuum of the Alexandroff duplicate bounds the size of the space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.density-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.SmallDensity.duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
has [density at most continuum](../properties/density-at-most-c.md), then $X$
has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

For each $x\in X$ the outer point above $x$ is isolated. Every dense
set in the duplicate contains all these points, so it has size at least $|X|$. $\blacksquare$
