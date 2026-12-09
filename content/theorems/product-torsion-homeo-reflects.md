---
name: Product of nonempty spaces reflects torsion homeomorphism group
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.torsion-homeomorphism-group
  - arg1.torsion-homeomorphism-group
- - ~result.torsion-homeomorphism-group
  - arg2.torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.prod_torsion_reflects
lean_proof: ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects
  (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects
  (X := X) (Y := Y)).2)⟩
---
## Statement

For nonempty spaces $X$ and $Y$, if $X \times Y$ has [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), then both $X$ and $Y$ do.

## Proof

Since $X$ and $Y$ are nonempty, the maps $f \mapsto f \times \operatorname{id}_Y$ and $g \mapsto \operatorname{id}_X \times g$ embed $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ into $\operatorname{Homeo}(X \times Y)$ and preserve fixed points. $\blacksquare$
