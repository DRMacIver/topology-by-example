---
name: 'Cocountable refinements preserving connectedness'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, ~arg1.connected, result.connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.CocountableRefinement.preconnectedSpace
lean_proof: >-
  fun hb ht hx ↦ TopologyByExample.CocountableRefinement.preconnectedSpace
---
## Statement

If $X$ is a nontrivial [Baire](../properties/baire.md)
[$T_1$](../properties/t1.md) [connected](../properties/connected.md)
space, its [cocountable refinement](../operators/cocountable-refinement.md)
is connected.

## Proof

The original space has no isolated point, since an open singleton
would be clopen. A separation in the refinement would lift to two
nonempty disjoint [open supports](cocountable-refinement-open-supports.md)
covering $X$, contradicting connectedness. $\blacksquare$
