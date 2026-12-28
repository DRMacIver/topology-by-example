---
name: 'Compact subsets of Hausdorff $\Delta$-spaces with $G_\delta$ points'
kind: implication
hypotheses: [t2, delta-set-space, gdelta-points]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.DeltaSetSpace.compactSetsCountable_of_gdeltaPoints
---
## Statement

A [Hausdorff](../properties/t2.md) [$\Delta$-space](../properties/delta-set-space.md)
with [$G_\delta$ points](../properties/gdelta-points.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Every compact subspace is regular and Lindelöf, and it is
[scattered](t2-delta-set-space-compact-subsets.md). Its points
are still $G_\delta$ sets by restriction, so
[it is countable](regular-lindelof-scattered-gdelta-points-implies-countable.md).
$\blacksquare$
