---
name: 'Cocountable refinements preserve the Hausdorff property'
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: t2
status: lean
lean: TopologyByExample.CocountableRefinement.t2Space
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a [Hausdorff](../properties/t2.md) space is Hausdorff.

## Proof

Disjoint open neighbourhoods of distinct points are still open in
the refinement. $\blacksquare$
