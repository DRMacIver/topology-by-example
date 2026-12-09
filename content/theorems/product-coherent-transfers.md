---
name: Coherence of products with a finite factor and reflection onto factors
kind: transfer
operator: product
clauses:
  - [~result.coherent, arg1.coherent]
  - [~result.coherent, arg2.coherent]
  - [~arg1.coherent, ~arg2.finite, result.coherent]
  - [~arg1.finite, ~arg2.coherent, result.coherent]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.coherentSpace_prod_of_finite_right
lean_proof: "⟨fun h ↦ @TopologyByExample.coherentSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.coherentSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.coherentSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.coherentSpace_prod_of_finite_left X Y _ _ h₁ h₂⟩"
---
## Statement

For nonempty spaces $X$ and $Y$, if $X \times Y$ is [coherent](../properties/coherent.md), then both $X$ and $Y$ are coherent; conversely, if one factor is coherent and the other is [finite](../properties/finite.md), then $X \times Y$ is coherent.

## Proof

*Reflection.* Fixing a point in one factor embeds the other as a fibre whose compact saturated sets extend to compact saturated fibres in $X \times Y$.

*Finite factor.* Every compact saturated subset of $X \times Y$ decomposes as a finite union of fibres $K_y \times \{y\}$ indexed by the finite factor, where each $K_y$ is compact and saturated, so binary intersections are finite unions of compact sets. $\blacksquare$
