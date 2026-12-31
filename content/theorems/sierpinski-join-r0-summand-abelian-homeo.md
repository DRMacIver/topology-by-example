---
name: A Sierpiński join with an R₀ summand has an abelian homeomorphism group when both summands do
kind: transfer
operator: sierpinski-join
clauses:
- - ~arg1.r0
  - ~arg1.abelian-homeomorphism-group
  - ~arg2.abelian-homeomorphism-group
  - result.abelian-homeomorphism-group
- - ~arg2.r0
  - ~arg1.abelian-homeomorphism-group
  - ~arg2.abelian-homeomorphism-group
  - result.abelian-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_abelian_of_r0_left
lean_proof: "⟨fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_abelian_of_r0_left, fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_abelian_of_r0_right⟩"
---
## Statement

If at least one of $X$ and $Y$ is [$R_0$](../properties/r0.md), and both $X$ and $Y$ have [abelian homeomorphism groups](../properties/abelian-homeomorphism-group.md), then $X \triangleleft Y$ has an abelian homeomorphism group.

## Proof

Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md), so $\operatorname{Homeo}(X \triangleleft Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$, and the product of two abelian groups is abelian. $\blacksquare$
