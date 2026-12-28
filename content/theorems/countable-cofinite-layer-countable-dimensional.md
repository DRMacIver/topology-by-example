---
name: Countable dimension after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.CofiniteLayer.countableDimensional_iff
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
of $X$ is [countable-dimensional](../properties/countable-dimensional.md)
if and only if $X$ is.

## Proof

Add the countably many singletons of the layer to any countable
cover of $X$ by zero-dimensional subspaces. In the converse
direction, intersect the covering sets with $X$. The traces of
a clopen base still form a clopen base. $\blacksquare$
