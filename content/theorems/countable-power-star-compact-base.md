---
name: 'Star-compactness descends from countable powers'
kind: transfer
operator: countable-power
clauses:
  - [~result.star-compact, arg1.star-compact]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.of_power
---
## Statement

If $X^{\mathbb N}$ is [star-compact](../properties/star-compact.md),
then $X$ is star-compact.

## Proof

Evaluation at the first coordinate is a [continuous surjection](family-star-continuous-images.md),
as constant sequences have the prescribed values. $\blacksquare$
