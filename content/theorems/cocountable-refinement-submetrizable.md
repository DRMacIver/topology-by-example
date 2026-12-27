---
name: 'Cocountable refinements preserve submetrizability'
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: submetrizable
status: lean
lean: TopologyByExample.CocountableRefinement.submetrizableSpace
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a [submetrizable](../properties/submetrizable.md) space is submetrizable.

## Proof

A metrizable topology coarser than the original topology is also
coarser than its refinement. $\blacksquare$
