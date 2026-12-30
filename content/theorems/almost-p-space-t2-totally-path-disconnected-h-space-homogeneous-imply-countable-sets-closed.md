---
name: Closed countable sets from homogeneity and an H-space unit
kind: implication
hypotheses: [almost-p-space, t2, totally-path-disconnected, h-space, homogeneous]
conclusion: countable-sets-closed
status: lean
lean: TopologyByExample.AlmostPSpace.closed_countable_of_unit
---
## Statement

A [homogeneous](../properties/homogeneous.md),
[totally path disconnected](../properties/totally-path-disconnected.md),
[Hausdorff](../properties/t2.md)
[almost P-space](../properties/almost-p-space.md) with an
[H-space structure](../properties/h-space.md)
has [all countable sets closed](../properties/countable-sets-closed.md).

## Proof

Countable sets are Lindelöf, and under these hypotheses
[all Lindelöf subspaces are closed](almost-p-space-homogeneous-h-space-closed-lindelof.md). $\blacksquare$
