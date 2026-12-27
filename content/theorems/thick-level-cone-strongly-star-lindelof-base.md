---
name: 'Strong star-Lindelöfness descends from thick level cones'
kind: transfer
operator: thick-level-cone
clauses:
  - [~result.strongly-star-lindelof, arg1.strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.PointStar.of_level
---
## Statement

If the [thick level cone](../operators/thick-level-cone.md) over $X$ is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md), then $X$ is strongly star-Lindelöf.

## Proof

The empty base satisfies the condition vacuously.
Otherwise project onto $X$ off the apex, with any value at the apex.
This projection is continuous on the open part off the apex.
For a fixed level point $y$ the closed copy $X\times\{y\}$ maps
onto $X$. Apply the [closed set criterion for points](point-star-continuity-near-closed-sets.md). $\blacksquare$
