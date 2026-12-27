---
name: 'Factors of a nonempty star-Lindelöf product'
kind: transfer
operator: product
clauses:
  - [~result.star-lindelof, arg1.star-lindelof]
  - [~result.star-lindelof, arg2.star-lindelof]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.factors
---
## Statement

If $X\times Y$ is nonempty and [star-Lindelöf](../properties/star-lindelof.md),
then both $X$ and $Y$ are star-Lindelöf.

## Proof

Each projection is a [continuous surjection](family-star-continuous-images.md)
since neither factor is empty. $\blacksquare$
