---
name: 'Star-Lindelöfness descends from thick level cones'
kind: transfer
operator: thick-level-cone
clauses:
  - [~result.star-lindelof, arg1.star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.of_level
---
## Statement

If the [thick level cone](../operators/thick-level-cone.md) over $X$ is
[star-Lindelöf](../properties/star-lindelof.md), then $X$ is star-Lindelöf.

## Proof

The empty base satisfies the condition vacuously.
Otherwise project onto $X$ off the apex, with any value at the apex.
This projection is continuous on the open part off the apex.
For a fixed level point $y$ the closed copy $X\times\{y\}$ maps
onto $X$. If $k$ is the level of $y$, the set of points at
levels below $2(k+1)$ is a closed neighbourhood of this copy missing
the apex. It is closed since its complement is an open tail with the
apex, and each point of the copy has a neighbourhood using only levels
at most $k+1$. Apply the [closed set criterion for families](family-star-continuity-near-closed-sets.md). $\blacksquare$
