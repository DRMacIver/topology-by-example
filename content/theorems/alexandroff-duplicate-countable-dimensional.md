---
name: Countable dimension of the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.AlexandroffDuplicate.countableDimensional_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[countable-dimensional](../properties/countable-dimensional.md) if and only if $X$ is.

## Proof

The copy of $X$ has its original topology. Intersecting a countable cover
by zero-dimensional subspaces with this copy gives such a cover of $X$,
since zero-dimensionality passes to subspaces. Conversely, to a countable
cover of $X$ by zero-dimensional subspaces adjoin the outer layer,
which is discrete. $\blacksquare$
