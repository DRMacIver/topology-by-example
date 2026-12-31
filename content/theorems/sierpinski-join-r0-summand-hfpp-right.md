---
name: A Sierpiński join with an R₀ summand has the homeomorphism fixed-point property when the lower summand does
kind: transfer
operator: sierpinski-join
clauses:
- - ~arg1.r0
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.r0
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_hfpp_of_right_of_r0_left
lean_proof: "⟨fun hr h2 ↦ by let _ := hr; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_hfpp_of_right_of_r0_left, fun hr h2 ↦ by let _ := hr; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_hfpp_of_right_of_r0_right⟩"
---
## Statement

If at least one of $X$ and $Y$ is [$R_0$](../properties/r0.md) and $Y$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md), then $X \triangleleft Y$ has the homeomorphism fixed-point property.

## Proof

Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md), so it restricts to an autohomeomorphism of $Y$, which fixes some point of $Y$. $\blacksquare$
