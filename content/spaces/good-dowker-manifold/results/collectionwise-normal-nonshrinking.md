---
name: A collectionwise normal manifold that fails shrinking
status: lean
lean: TopologyByExample.ChartShrinking.good_example
order: 20
---
## Statement

Under [club guessing with cofinal intersections](../../../axioms/club-guessing-star.md),
Good’s Dowker manifold is [collectionwise normal](../../../properties/collectionwise-normal.md)
and [locally modelled on Euclidean half-spaces](../../../properties/locally-euclidean-half-space.md),
but it fails [shrinking](../../../properties/shrinking.md).

## Proof

The manifold is [normal](../normal.md), [Hausdorff](../t2.md) and has
[countable extent](../countable-extent.md). These properties
[imply collectionwise normality](../../../theorems/countable-extent-normal-hausdorff-implies-collectionwise-normal.md).
Its [plane charts](../locally-n-euclidean.md) can be restricted to
open balls and placed in the interior of a half-plane.

[Shrinking implies countable paracompactness](../../../theorems/shrinking-implies-countably-paracompact.md),
which [implies countable metacompactness](../../../theorems/countably-paracompact-implies-countably-metacompact.md).
Here [countable metacompactness fails](../countably-metacompact.md).
$\blacksquare$
