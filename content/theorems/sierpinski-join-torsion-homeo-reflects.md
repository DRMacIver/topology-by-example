---
name: A Sierpiński join reflects having a torsion homeomorphism group
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.torsion-homeomorphism-group
  - arg1.torsion-homeomorphism-group
- - ~result.torsion-homeomorphism-group
  - arg2.torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_torsion_reflects
lean_proof: "⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_torsion_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_torsion_reflects (X := X) (Y := Y)).2)⟩"
---
## Statement

If $X \triangleleft Y$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), then both $X$ and $Y$ do.

## Proof

Both $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ embed as subgroups of $\operatorname{Homeo}(X \triangleleft Y)$ by acting as the identity on the complementary summand. $\blacksquare$
