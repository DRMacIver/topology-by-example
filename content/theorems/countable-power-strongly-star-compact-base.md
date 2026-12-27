---
name: 'Strong star-compactness descends from countable powers'
kind: transfer
operator: countable-power
clauses:
  - [~result.strongly-star-compact, arg1.strongly-star-compact]
status: lean
lean: TopologyByExample.StarCover.PointStar.of_power
---
## Statement

If $X^{\mathbb N}$ is [strongly star-compact](../properties/strongly-star-compact.md),
then $X$ is strongly star-compact.

## Proof

Evaluation at the first coordinate is a [continuous surjection](point-star-continuous-images.md),
as constant sequences have the prescribed values. $\blacksquare$
