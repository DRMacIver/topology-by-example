---
name: 'Strong star-Lindelöfness descends from countable powers'
kind: transfer
operator: countable-power
clauses:
  - [~result.strongly-star-lindelof, arg1.strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.PointStar.of_power
---
## Statement

If $X^{\mathbb N}$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md),
then $X$ is strongly star-Lindelöf.

## Proof

Evaluation at the first coordinate is a [continuous surjection](point-star-continuous-images.md),
as constant sequences have the prescribed values. $\blacksquare$
