---
name: A Sierpiński join with an R₀ summand is rigid when both summands are
kind: transfer
operator: sierpinski-join
clauses:
- - ~arg1.r0
  - ~arg1.rigid
  - ~arg2.rigid
  - result.rigid
- - ~arg2.r0
  - ~arg1.rigid
  - ~arg2.rigid
  - result.rigid
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_rigid_of_r0_left
lean_proof: "⟨fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_rigid_of_r0_left, fun hr h1 h2 ↦ by let _ := hr; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sierpinskiJoin_rigid_of_r0_right⟩"
---
## Statement

If at least one of $X$ and $Y$ is [$R_0$](../properties/r0.md), and both $X$ and $Y$ are [rigid](../properties/rigid.md), then $X \triangleleft Y$ is rigid.

## Proof

Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md) and so restricts to autohomeomorphisms of $X$ and of $Y$. When both summands are rigid, both restrictions are identity maps, so the autohomeomorphism is the identity. $\blacksquare$
