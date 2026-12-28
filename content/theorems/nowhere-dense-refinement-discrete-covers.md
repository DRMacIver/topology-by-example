---
name: Discrete covers in the nowhere dense refinement
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.sigma-discrete, result.sigma-discrete]
  - [~arg1.sigma-closed-discrete, result.sigma-closed-discrete]
  - [~arg1.weakly-sigma-discrete, result.weakly-sigma-discrete]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.sigmaDiscrete
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.NowhereDenseRefinement.sigmaDiscrete _ _ h,
   fun h ↦ @TopologyByExample.NowhereDenseRefinement.sigmaClosedDiscrete _ _ h,
   fun h ↦ @TopologyByExample.NowhereDenseRefinement.weaklySigmaDiscrete _ _ h⟩
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
preserves [σ-discreteness](../properties/sigma-discrete.md),
[σ-closed-discreteness](../properties/sigma-closed-discrete.md)
and [weak σ-discreteness](../properties/weakly-sigma-discrete.md).

## Proof

Refining a topology preserves discreteness of subspaces and
closedness of sets. Thus the original countable cover by discrete
subspaces still works, including any requirement that the members
or their finite initial unions be closed. $\blacksquare$
