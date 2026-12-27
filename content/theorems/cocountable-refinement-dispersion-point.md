---
name: 'Cocountable refinements preserving dispersion points'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.has-dispersion-point, result.has-dispersion-point]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.CocountableRefinement.hasDispersionPoint
lean_proof: >-
  fun hb ht hx ↦ TopologyByExample.CocountableRefinement.hasDispersionPoint
---
## Statement

If a nontrivial [Baire](../properties/baire.md)
[$T_1$](../properties/t1.md) space $X$ has a
[dispersion point](../properties/has-dispersion-point.md), so does
its [cocountable refinement](../operators/cocountable-refinement.md).

## Proof

The refinement is [connected](cocountable-refinement-connected.md).
Any connected subset of it avoiding the original dispersion point is
still connected in the original topology by continuity of the identity
map. It therefore has at most one point. $\blacksquare$
