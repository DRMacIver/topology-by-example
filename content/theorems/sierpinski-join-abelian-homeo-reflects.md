---
name: A Sierpiński join reflects having an abelian homeomorphism group
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.abelian-homeomorphism-group
  - arg1.abelian-homeomorphism-group
- - ~result.abelian-homeomorphism-group
  - arg2.abelian-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_abelian_reflects
lean_proof: "⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_abelian_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_abelian_reflects (X := X) (Y := Y)).2)⟩"
---
## Statement

If $X \triangleleft Y$ has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md), then both $X$ and $Y$ do.

## Proof

Both $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ embed as subgroups of $\operatorname{Homeo}(X \triangleleft Y)$ by acting as the identity on the complementary summand. $\blacksquare$
