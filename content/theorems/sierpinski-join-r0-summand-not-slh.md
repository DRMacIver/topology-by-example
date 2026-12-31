---
name: A Sierpiński join of nonempty spaces with an R₀ summand is not strongly locally homogeneous
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.r0
  - ~result.strongly-locally-homogeneous
- - ~arg2.r0
  - ~result.strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_slh_of_r0_left
lean_proof: "⟨fun hr h ↦ by let _ := hr; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_slh_of_r0_left h, fun hr h ↦ by let _ := hr; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_slh_of_r0_right h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and at least one of them is [$R_0$](../properties/r0.md), then $X \triangleleft Y$ is not [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Choose $x \in X$ and $y \in Y$. Every open neighbourhood of $x$ contains $Y$ and hence $y$. Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md), so none maps $x$ to $y$. Thus no open set $U$ containing $x$ has the property that any two of its points are related by an autohomeomorphism supported in $U$. $\blacksquare$
