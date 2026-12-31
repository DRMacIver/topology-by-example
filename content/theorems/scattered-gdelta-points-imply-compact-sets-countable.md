---
name: 'Compact subsets of scattered spaces with $G_\delta$ points'
kind: implication
hypotheses: [scattered, gdelta-points]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.ScatteredSpace.compactSetsCountable
---
## Statement

A [scattered](../properties/scattered.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Let $K$ be a compact subspace. Every nonempty subset of $K$ has a point
isolated in it, and intersecting the open sets witnessing a $G_\delta$
singleton with $K$ gives the same property in $K$. Every open cover
of $K$ has a finite subcover, so $K$ is both Lindelöf and countably
metacompact. The [countability criterion for scattered Lindelöf spaces](countably-metacompact-lindelof-scattered-gdelta-points-implies-countable.md)
now applies to $K$. $\blacksquare$
