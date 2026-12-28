---
name: Lindelöf squares and countable deletions
kind: transfer
operator: cocountable-refinement
rule: iff-all
property: lindelof-square
status: lean
lean: TopologyByExample.CocountableRefinement.square_iff
---
## Statement

A space has a [Lindelöf square](../properties/lindelof-square.md) if and
only if its [cocountable refinement](../operators/cocountable-refinement.md)
has a Lindelöf square.

## Proof

Apply the [product equivalence](cocountable-refinement-product-lindelof.md)
first to one factor and then, after interchanging the coordinates,
to the other. $\blacksquare$
