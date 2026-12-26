---
name: 'Dense isolated points in the one-point compactification'
kind: transfer
operator: one-point-compactification
rule: iff-all
property: dense-isolated-points
status: lean
lean: TopologyByExample.DenseIsolatedPoints.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [dense isolated points](../properties/dense-isolated-points.md)
if and only if $X$ does.

## Proof

The property restricts to the open subspace $X$. Conversely, isolated
points of $X$ remain isolated in $X^*$. If $X$ is noncompact it is dense
in $X^*$, and if $X$ is compact the additional point is itself isolated. $\blacksquare$
