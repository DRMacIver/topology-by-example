---
name: The Q-space property after countable deletions
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: every-subset-gdelta
status: lean
lean: TopologyByExample.CocountableRefinement.everySubsetGDelta
lean_proof: TopologyByExample.CocountableRefinement.everySubsetGDelta h1
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a [Q-space](../properties/every-subset-gdelta.md) is a Q-space.

## Proof

Every subset is already a countable intersection of open sets in
the original topology. Each of these open sets remains open. $\blacksquare$
