---
name: 'The one-point compactification preserves and reflects $T_{1/2}$'
kind: transfer
operator: one-point-compactification
rule: iff-all
property: t-half
status: lean
lean: TopologyByExample.THalfSpace.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [$T_{1/2}$](../properties/t-half.md) if and only if $X$ is.

## Proof

The property is [hereditary](subspace-t-half.md). Conversely, an open
singleton in $X$ stays open in $X^*$, and a closed singleton stays closed
because it is compact. The new singleton is closed. $\blacksquare$
