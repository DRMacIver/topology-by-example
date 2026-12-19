---
name: Well-filteredness from a $G_\delta$ diagonal and unique sequential limits
kind: implication
hypotheses: [gdelta-diagonal, unique-sequential-limits]
conclusion: well-filtered
status: lean
lean: TopologyByExample.CompactSequenceTests.wellFiltered_diagonal
---
## Statement

Every space with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
and [unique sequential limits](../properties/unique-sequential-limits.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

The diagonal condition gives
[$G_\delta$ points](gdelta-diagonal-implies-gdelta-points.md)
and makes every compact subspace
[sequentially compact](compact-subspace-diagonal-sequences.md).
With uniqueness of sequential limits these are the hypotheses of the
[well-filteredness criterion](sequential-compact-subsets-us-gdelta-well-filtered.md).
$\blacksquare$
