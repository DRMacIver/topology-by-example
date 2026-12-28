---
name: Weak σ-discreteness after countable deletions
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: weakly-sigma-discrete
status: lean
lean: TopologyByExample.CocountableRefinement.weaklySigmaDiscrete
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a [weakly σ-discrete](../properties/weakly-sigma-discrete.md) space
is weakly σ-discrete.

## Proof

Take a countable cover by discrete sets whose finite initial unions
are closed. Each set stays discrete and each initial union remains
closed in the finer topology. $\blacksquare$
