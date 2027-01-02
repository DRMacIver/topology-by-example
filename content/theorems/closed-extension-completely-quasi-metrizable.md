---
name: The closed extension is completely quasi-metrizable iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: completely-quasi-metrizable
status: lean
lean: TopologyByExample.ClosedExtension.completelyQuasiMetrizableSpace_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md) if and only if $X$ is.

## Proof

Use the [extension quasi-metric](closed-extension-quasi-metrizable.md) starting from a Smyth-complete one. A forward Cauchy sequence can eventually cross between $X$ and the new point only in the zero-distance direction. It therefore stays on one side from some stage on, where it has a symmetric limit. Conversely $X$ is closed, so apply the [subspace theorem](completely-quasi-metrizable-subspaces.md). $\blacksquare$
