---
name: Countable dimension of the closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.ClosedExtension.countableDimensional_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[countable-dimensional](../properties/countable-dimensional.md) if and only if $X$ is.

## Proof

The copy of $X$ has its original topology. Intersecting a countable cover
by zero-dimensional subspaces with this copy gives such a cover of $X$,
since zero-dimensionality passes to subspaces. Conversely, to a countable
cover of $X$ by zero-dimensional subspaces adjoin the new singleton,
which is discrete. $\blacksquare$
