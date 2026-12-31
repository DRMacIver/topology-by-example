---
name: A Sierpiński join with an R₀ summand has a countable homeomorphism group when both summands do
kind: transfer
operator: sierpinski-join
clauses:
- - ~arg1.r0
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg2.r0
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_countableHomeo_of_r0_left
lean_proof: "⟨fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_countableHomeo_of_r0_left, fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_countableHomeo_of_r0_right⟩"
---
## Statement

If at least one of $X$ and $Y$ is [$R_0$](../properties/r0.md), and both $X$ and $Y$ have [countable homeomorphism groups](../properties/countable-homeomorphism-group.md), then $X \triangleleft Y$ has a countable homeomorphism group.

## Proof

Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md), so $\operatorname{Homeo}(X \triangleleft Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$, which is countable when both factors are countable. $\blacksquare$
