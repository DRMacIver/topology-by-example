---
name: 'Star-Lindelöfness descends from countable powers'
kind: transfer
operator: countable-power
clauses:
  - [~result.star-lindelof, arg1.star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.of_power
---
## Statement

If $X^{\mathbb N}$ is [star-Lindelöf](../properties/star-lindelof.md),
then $X$ is star-Lindelöf.

## Proof

Evaluation at the first coordinate is a [continuous surjection](family-star-continuous-images.md),
as constant sequences have the prescribed values. $\blacksquare$
