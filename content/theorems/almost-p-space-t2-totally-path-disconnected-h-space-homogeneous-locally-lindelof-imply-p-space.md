---
name: Homogeneous locally Lindelöf totally path disconnected Hausdorff almost P-spaces with an H-space structure are P-spaces
kind: implication
hypotheses: [t2, totally-path-disconnected, h-space, homogeneous, locally-lindelof, almost-p-space]
conclusion: p-space
status: lean
lean: TopologyByExample.AlmostPSpace.pSpace_of_local_unit
---
## Statement

A [homogeneous](../properties/homogeneous.md),
[totally path disconnected](../properties/totally-path-disconnected.md),
[Hausdorff](../properties/t2.md)
[almost P-space](../properties/almost-p-space.md) with an
[H-space structure](../properties/h-space.md)
is a [P-space](../properties/p-space.md) if it is
[locally Lindelöf](../properties/locally-lindelof.md).

## Proof

Take $x\in G=\bigcap_n U_n$ with each $U_n$ open. Let $K$ be a
Lindelöf neighbourhood of $x$. The set $K\setminus G$ is a countable
union of relatively closed subsets of $K$, hence Lindelöf. Thus
[it is closed](almost-p-space-homogeneous-h-space-closed-lindelof.md)
in the whole space. Removing this set from $K$ leaves a neighbourhood
of $x$ contained in $G$. $\blacksquare$
