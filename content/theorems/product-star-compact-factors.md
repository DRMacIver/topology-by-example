---
name: 'Factors of a nonempty star-compact product'
kind: transfer
operator: product
clauses:
  - [~result.star-compact, arg1.star-compact]
  - [~result.star-compact, arg2.star-compact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.factors
---
## Statement

If $X\times Y$ is nonempty and [star-compact](../properties/star-compact.md),
then both $X$ and $Y$ are star-compact.

## Proof

Each projection is a [continuous surjection](family-star-continuous-images.md)
since neither factor is empty. $\blacksquare$
