---
name: 'Strong star-compactness descends from uniform-height cones'
kind: transfer
operator: uniform-cone
clauses:
  - [~result.strongly-star-compact, arg1.strongly-star-compact]
status: lean
lean: TopologyByExample.StarCover.PointStar.of_cone
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) over $X$
is [strongly star-compact](../properties/strongly-star-compact.md), then $X$ is strongly
star-compact.

## Proof

The empty base satisfies the condition
vacuously. Otherwise project the part of positive height onto $X$,
sending the apex to an arbitrary point of $X$. This is continuous
on the open part of positive height and maps the closed set at
height one onto $X$. Apply the [closed set criterion for points](point-star-continuity-near-closed-sets.md). $\blacksquare$
