---
name: A Sierpiński join reflects having a finite homeomorphism group
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.finite-homeomorphism-group
  - arg1.finite-homeomorphism-group
- - ~result.finite-homeomorphism-group
  - arg2.finite-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_finiteHomeo_reflects
lean_proof: "⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_finiteHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_finiteHomeo_reflects (X := X) (Y := Y)).2)⟩"
---
## Statement

If $X \triangleleft Y$ has a [finite homeomorphism group](../properties/finite-homeomorphism-group.md), then both $X$ and $Y$ do.

## Proof

Both $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ embed into $\operatorname{Homeo}(X \triangleleft Y)$ by acting as the identity on the complementary summand. $\blacksquare$
