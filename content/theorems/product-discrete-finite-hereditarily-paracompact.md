---
name: A discrete space times a finite space is hereditarily paracompact
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.discrete, ~arg2.finite, result.hereditarily-paracompact]
  - [~arg1.finite, ~arg2.discrete, result.hereditarily-paracompact]
status: lean
lean: TopologyByExample.RefinementRetracts.hereditarilyParacompact_discrete_prod_finite
lean_proof: "⟨fun _ _ ↦ TopologyByExample.RefinementRetracts.hereditarilyParacompact_discrete_prod_finite, fun _ _ ↦ TopologyByExample.RefinementRetracts.hereditarilyParacompact_finite_prod_discrete⟩"
---
## Statement

The [product](../operators/product.md) of a [discrete](../properties/discrete.md)
space with a [finite](../properties/finite.md) space is
[hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Every subspace is partitioned into finite open fibres over the discrete factor.
Given an open cover, choose one member for each point and intersect it with the
fibre containing that point. The resulting open refinement is locally finite,
since each fibre meets at most as many members as it has points. $\blacksquare$
