---
name: A Sierpiński join with an R₀ summand reflects having finitely many orbits to both summands
kind: transfer
operator: sierpinski-join
clauses:
- - ~arg1.r0
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg1.r0
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg2.r0
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg2.r0
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_finitelyManyOrbits_reflects_of_r0_left
lean_proof: "⟨fun hr h ↦ by let _ := hr; let _ := h; exact (TopologyByExample.HomeoGroups.sierpinskiJoin_finitelyManyOrbits_reflects_of_r0_left (X := X) (Y := Y)).1, fun hr h ↦ by let _ := hr; let _ := h; exact (TopologyByExample.HomeoGroups.sierpinskiJoin_finitelyManyOrbits_reflects_of_r0_left (X := X) (Y := Y)).2, fun hr h ↦ by let _ := hr; let _ := h; exact (TopologyByExample.HomeoGroups.sierpinskiJoin_finitelyManyOrbits_reflects_of_r0_right (X := X) (Y := Y)).1, fun hr h ↦ by let _ := hr; let _ := h; exact (TopologyByExample.HomeoGroups.sierpinskiJoin_finitelyManyOrbits_reflects_of_r0_right (X := X) (Y := Y)).2⟩"
---
## Statement

If at least one of $X$ and $Y$ is [$R_0$](../properties/r0.md) and $X \triangleleft Y$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md), then both $X$ and $Y$ have finitely many orbits.

## Proof

Since one summand is $R_0$, [every autohomeomorphism of $X \triangleleft Y$ preserves $X$ and $Y$](../operators/sierpinski-join.md). So every autohomeomorphism of $X \triangleleft Y$ restricts to autohomeomorphisms of $X$ and $Y$, and every autohomeomorphism of $X$ or $Y$ extends to $X \triangleleft Y$ by the identity on the other summand. The orbits of $X \triangleleft Y$ are therefore the orbits of $X$ together with the orbits of $Y$. $\blacksquare$
