---
name: σ-discreteness after countable deletions
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: sigma-discrete
status: lean
lean: TopologyByExample.CocountableRefinement.sigmaDiscrete
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a [σ-discrete](../properties/sigma-discrete.md) space is σ-discrete.

## Proof

Use the original countable cover by discrete sets. The open sets
isolating individual points in each member are still open in the
refined topology. $\blacksquare$
