---
name: σ-closed-discreteness after countable deletions
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: sigma-closed-discrete
status: lean
lean: TopologyByExample.CocountableRefinement.sigmaClosedDiscrete
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a [σ-closed-discrete](../properties/sigma-closed-discrete.md) space
is σ-closed-discrete.

## Proof

Each member of a countable closed discrete cover remains closed
in the refinement. Since the old open sets still isolate its points
in the subspace topology, it remains discrete as well. $\blacksquare$
