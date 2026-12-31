---
name: A Sierpiński join of nonempty spaces with an R₀ summand is not homogeneous
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.r0
  - ~result.homogeneous
- - ~arg2.r0
  - ~result.homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_homogeneous_of_r0_left
lean_proof: "⟨fun hr h ↦ by let _ := hr; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_homogeneous_of_r0_left h, fun hr h ↦ by let _ := hr; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_homogeneous_of_r0_right h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and at least one of them is [$R_0$](../properties/r0.md), then $X \triangleleft Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

Every autohomeomorphism preserves $X$, so no autohomeomorphism maps a point of $X$ into the nonempty summand $Y$. $\blacksquare$
