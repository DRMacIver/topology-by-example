---
name: Collectionwise normal cones over normal spaces with a countably compact core
kind: general
concerns:
  properties: [normal, countably-compact, collectionwise-normal]
  operators: [uniform-cone]
status: lean
lean: TopologyByExample.UniformCone.collectionwiseNormal_of_isCountablyCompact
---
## Statement

Let $X$ be [normal](../properties/normal.md) and suppose a
[countably compact](../properties/countably-compact.md) subset $K$
contains all its nonisolated points. The
[uniform-height cone](../operators/uniform-cone.md) over $X$ is
[collectionwise normal](../properties/collectionwise-normal.md).

## Proof

The space $X$ is
[countably paracompact](countably-compact-set-plus-isolated-points-countably-paracompact.md),
so the cone is [normal](uniform-cone-normal-countably-paracompact.md).
The cone over $K$ is [countably compact](uniform-cone-countably-compact.md)
and maps continuously into the full cone by inclusion on the positive
part and by sending apex to apex. Indeed, a strip about the apex pulls
back to a strip of the same height.

The remaining points form the open subspace
$(X\setminus K)\times(0,1]$. The first factor is discrete, so this
product is metrizable and hence collectionwise normal. The
[criterion for an open subspace and a countably compact image](countably-compact-image-open-collectionwise-normal.md)
now applies. $\blacksquare$
