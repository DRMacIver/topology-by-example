---
name: Disjoint sum reflects having a countable homeomorphism group
kind: transfer
operator: sum
clauses:
- - ~result.countable-homeomorphism-group
  - arg1.countable-homeomorphism-group
- - ~result.countable-homeomorphism-group
  - arg2.countable-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sum_countableHomeo_reflects
lean_proof: ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_countableHomeo_reflects
  (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_countableHomeo_reflects
  (X := X) (Y := Y)).2)⟩
---
## Statement

If a disjoint sum $X \sqcup Y$ has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md), then both $X$ and $Y$ do.

## Proof

Both $\operatorname{Homeo}(X)$ and $\operatorname{Homeo}(Y)$ embed as subgroups of $\operatorname{Homeo}(X \sqcup Y)$ by acting as the identity on the complementary summand. $\blacksquare$
