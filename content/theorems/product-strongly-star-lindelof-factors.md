---
name: 'Factors of a nonempty strongly star-Lindelöf product'
kind: transfer
operator: product
clauses:
  - [~result.strongly-star-lindelof, arg1.strongly-star-lindelof]
  - [~result.strongly-star-lindelof, arg2.strongly-star-lindelof]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.StarCover.PointStar.factors
---
## Statement

If $X\times Y$ is nonempty and [strongly star-Lindelöf](../properties/strongly-star-lindelof.md),
then both $X$ and $Y$ are strongly star-Lindelöf.

## Proof

Each projection is a [continuous surjection](point-star-continuous-images.md)
since neither factor is empty. $\blacksquare$
