---
name: Product of nonempty spaces reflects homeomorphism fixed-point property
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.homeomorphism-fixed-point-property
  - arg1.homeomorphism-fixed-point-property
- - ~result.homeomorphism-fixed-point-property
  - arg2.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.prod_hfpp_reflects
lean_proof: ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_hfpp_reflects
  (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_hfpp_reflects
  (X := X) (Y := Y)).2)⟩
---
## Statement

For nonempty spaces $X$ and $Y$, if $X \times Y$ has [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md), then both $X$ and $Y$ do.

## Proof

Since $X$ and $Y$ are nonempty, the maps $f \mapsto f \times \operatorname{id}_Y$ and $g \mapsto \operatorname{id}_X \times g$ embed $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ into $\operatorname{Homeo}(X \times Y)$ and preserve fixed points. $\blacksquare$
