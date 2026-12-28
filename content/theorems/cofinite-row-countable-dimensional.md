---
name: Countable dimension of cofinite row extensions
kind: transfer
operator: cofinite-row
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.CofiniteRow.countableDimensional_iff
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of $X$
is [countable-dimensional](../properties/countable-dimensional.md)
if and only if $X$ is.

## Proof

Adjoin the discrete row to any countable cover of $X$ by
zero-dimensional subspaces. Conversely, countable dimension
[passes to subspaces](subspace-countable-dimensional.md). $\blacksquare$
