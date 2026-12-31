---
name: A Sierpiński join with an R₀ summand has a finite homeomorphism group when both summands do
kind: transfer
operator: sierpinski-join
clauses:
- - ~arg1.r0
  - ~arg1.finite-homeomorphism-group
  - ~arg2.finite-homeomorphism-group
  - result.finite-homeomorphism-group
- - ~arg2.r0
  - ~arg1.finite-homeomorphism-group
  - ~arg2.finite-homeomorphism-group
  - result.finite-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_finiteHomeo_of_r0_left
lean_proof: "⟨fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_finiteHomeo_of_r0_left, fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_finiteHomeo_of_r0_right⟩"
---
## Statement

If at least one of $X$ and $Y$ is [$R_0$](../properties/r0.md), and both $X$ and $Y$ have [finite homeomorphism groups](../properties/finite-homeomorphism-group.md), then $X \triangleleft Y$ has a finite homeomorphism group.

## Proof

Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md), so $\operatorname{Homeo}(X \triangleleft Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$, which is finite when both factors are finite. $\blacksquare$
