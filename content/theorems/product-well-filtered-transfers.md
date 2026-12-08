---
name: Well-filteredness of products with a finite factor and reflection onto factors
kind: transfer
operator: product
clauses:
  - [~result.well-filtered, arg1.well-filtered]
  - [~result.well-filtered, arg2.well-filtered]
  - [~arg1.well-filtered, ~arg2.finite, result.well-filtered]
  - [~arg1.finite, ~arg2.well-filtered, result.well-filtered]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.wellFilteredSpace_prod_of_finite_right
lean_proof: "⟨fun h ↦ @TopologyByExample.wellFilteredSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.wellFilteredSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.wellFilteredSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.wellFilteredSpace_prod_of_finite_left X Y _ _ h₁ h₂⟩"
---
## Statement

For nonempty spaces $X$ and $Y$, if $X \times Y$ is [well-filtered](../properties/well-filtered.md), then both $X$ and $Y$ are well-filtered; conversely, if one factor is well-filtered and the other is [finite](../properties/finite.md), then $X \times Y$ is well-filtered.

## Proof

*Reflection.* Saturated compact subsets of a factor correspond to saturated compact fibres inside $X \times Y$.

*Finite factor.* A filtered family of compact saturated subsets of $X \times Y$ projects on each fibre of the finite factor to a filtered family of compact saturated subsets of the other factor; applying well-filteredness finitely many times and taking a common lower bound yields a single member inside any open superset of the intersection. $\blacksquare$
