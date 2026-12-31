---
name: A Sierpiński join of nonempty spaces with an R₀ summand is not uniquely homogeneous
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.r0
  - ~result.uniquely-homogeneous
- - ~arg2.r0
  - ~result.uniquely-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_uniquelyHomogeneous_of_r0_left
lean_proof: "⟨fun hr h ↦ by let _ := hr; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_uniquelyHomogeneous_of_r0_left h, fun hr h ↦ by let _ := hr; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_uniquelyHomogeneous_of_r0_right h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and at least one of them is [$R_0$](../properties/r0.md), then $X \triangleleft Y$ is not [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md). So no autohomeomorphism maps a point of the nonempty summand $X$ into the nonempty summand $Y$. $\blacksquare$
