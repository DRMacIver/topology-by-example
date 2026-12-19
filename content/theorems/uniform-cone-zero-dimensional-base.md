---
name: Uniform-height cones over zero-dimensional metrizable spaces
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.metrizable, ~arg1.second-countable, ~arg1.zero-dimensional, result.dim-at-most-one]
status: lean
lean: TopologyByExample.UniformCone.dimAtMostOne
lean_proof: "fun h k l ↦ by let := h; let := k; let := l; exact TopologyByExample.UniformCone.dimAtMostOne"
---
## Statement

Let $X$ be [second countable](../properties/second-countable.md),
[metrizable](../properties/metrizable.md) and
[zero-dimensional](../properties/zero-dimensional.md). Its
[uniform-height cone](../operators/uniform-cone.md) has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

The cone is metrizable and hence normal. Cover it by the singleton
apex and the closed subspaces of height at least $1/(n+1)$ for
$n=0,1,\ldots$. Each such subspace is a strip
$X\times[1/(n+1),1]$ of covering dimension at most one, since $X$
is zero-dimensional. The countable closed sum theorem gives the
same bound on the cone. $\blacksquare$
