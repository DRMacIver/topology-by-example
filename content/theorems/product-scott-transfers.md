---
name: Scott topology of products with a finite factor and reflection onto factors
kind: transfer
operator: product
clauses:
  - [~result.scott, arg1.scott]
  - [~result.scott, arg2.scott]
  - [~arg1.scott, ~arg2.finite, result.scott]
  - [~arg1.finite, ~arg2.scott, result.scott]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.scottTopologySpace_prod_of_finite_right
lean_proof: "⟨fun h ↦ @TopologyByExample.scottTopologySpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.scottTopologySpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.scottTopologySpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.scottTopologySpace_prod_of_finite_left X Y _ _ h₁ h₂⟩"
---
## Statement

For nonempty spaces $X$ and $Y$, if $X \times Y$ [has the Scott topology](../properties/scott.md), then both $X$ and $Y$ have the Scott topology; conversely, if one factor has the Scott topology and the other is [finite](../properties/finite.md), then $X \times Y$ has the Scott topology.

## Proof

*Reflection.* Pulling back a Scott-open subset of one factor along the projection gives a Scott-open subset of $X \times Y$, which is open and hence shows the original subset is open.

*Finite factor.* Every nonempty directed subset of a finite space has a maximum element, so Scott-openness in $X \times Y$ reduces fibrewise to Scott-openness in the other factor together with Alexandrov openness in the finite factor. $\blacksquare$
