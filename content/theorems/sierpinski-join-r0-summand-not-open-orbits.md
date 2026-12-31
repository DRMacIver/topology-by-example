---
name: A Sierpiński join of nonempty spaces with an R₀ summand does not have open orbits
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.r0
  - ~result.open-orbits
- - ~arg2.r0
  - ~result.open-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_openOrbits_of_r0_left
lean_proof: "⟨fun hr h ↦ by let _ := hr; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_openOrbits_of_r0_left h, fun hr h ↦ by let _ := hr; exact TopologyByExample.HomeoGroups.sierpinskiJoin_not_openOrbits_of_r0_right h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and at least one of them is [$R_0$](../properties/r0.md), then $X \triangleleft Y$ does not have [open orbits](../properties/open-orbits.md).

## Proof

Pick $x \in X$. Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md), so the orbit of $x$ is contained in $X$. Any open subset of $X \triangleleft Y$ containing $x$ must also contain the nonempty set $Y$, so the orbit of $x$ is not open. $\blacksquare$
