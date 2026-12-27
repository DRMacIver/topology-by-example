---
name: 'Factors of a nonempty strongly star-compact product'
kind: transfer
operator: product
clauses:
  - [~result.strongly-star-compact, arg1.strongly-star-compact]
  - [~result.strongly-star-compact, arg2.strongly-star-compact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.StarCover.PointStar.factors
---
## Statement

If $X\times Y$ is nonempty and [strongly star-compact](../properties/strongly-star-compact.md),
then both $X$ and $Y$ are strongly star-compact.

## Proof

Each projection is a [continuous surjection](point-star-continuous-images.md)
since neither factor is empty. $\blacksquare$
