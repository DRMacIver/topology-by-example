---
name: Countable dimension of the cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.CofinitePoint.countableDimensional_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[countable-dimensional](../properties/countable-dimensional.md) if and only if $X$ is.

## Proof

The copy of $X$ has its original topology. Intersecting a countable cover
by zero-dimensional subspaces with this copy gives such a cover of $X$,
since zero-dimensionality passes to subspaces. Conversely, to a countable
cover of $X$ by zero-dimensional subspaces adjoin the new singleton,
which is discrete. $\blacksquare$
