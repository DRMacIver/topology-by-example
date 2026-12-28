---
name: $\Delta$-spaces after countable deletions
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: delta-set-space
status: lean
lean: TopologyByExample.CocountableRefinement.delta
lean_proof: TopologyByExample.CocountableRefinement.delta h1
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a [$\Delta$-space](../properties/delta-set-space.md) is a $\Delta$-space.

## Proof

Given decreasing sets with empty intersection, expand them to open
sets with empty intersection in the original topology. These same
sets are open in the refinement. $\blacksquare$
