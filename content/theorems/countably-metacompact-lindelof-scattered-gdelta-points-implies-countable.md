---
name: 'Countably metacompact Lindelöf scattered spaces with $G_\delta$ points are countable'
kind: implication
hypotheses: [countably-metacompact, lindelof, scattered, gdelta-points]
conclusion: countable
status: lean
lean: TopologyByExample.ScatteredSpace.countable_of_gdelta_points
---
## Statement

A [countably metacompact](../properties/countably-metacompact.md)
[Lindelöf](../properties/lindelof.md) [scattered](../properties/scattered.md)
space with [$G_\delta$ points](../properties/gdelta-points.md)
is [countable](../properties/countable.md).

## Proof

The family of singletons consists of $G_\delta$ sets. In every
nonempty closed set there is an isolated point, giving a relatively
open singleton. Hence [countably many singletons cover the space](countably-metacompact-lindelof-gdelta-pieces.md).
$\blacksquare$
