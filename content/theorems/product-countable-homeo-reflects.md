---
name: Product of nonempty spaces reflects countable homeomorphism group
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.countable-homeomorphism-group
  - arg1.countable-homeomorphism-group
- - ~result.countable-homeomorphism-group
  - arg2.countable-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.prod_countableHomeo_reflects
lean_proof: ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects
  (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects
  (X := X) (Y := Y)).2)⟩
---
## Statement

For nonempty spaces $X$ and $Y$, if $X \times Y$ has [countable homeomorphism group](../properties/countable-homeomorphism-group.md), then both $X$ and $Y$ do.

## Proof

Since $X$ and $Y$ are nonempty, the maps $f \mapsto f \times \operatorname{id}_Y$ and $g \mapsto \operatorname{id}_X \times g$ embed $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ into $\operatorname{Homeo}(X \times Y)$ and preserve fixed points. $\blacksquare$
