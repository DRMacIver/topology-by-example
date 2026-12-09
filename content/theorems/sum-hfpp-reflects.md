---
name: Disjoint sum reflects the homeomorphism fixed-point property to at least one
  summand
kind: transfer
operator: sum
clauses:
- - ~result.homeomorphism-fixed-point-property
  - arg1.homeomorphism-fixed-point-property
  - arg2.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.sum_not_hfpp_of_both
lean_proof: fun h ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty
  X)) Or.inl fun h1 ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty
  Y)) Or.inr fun h2 ↦ False.elim (TopologyByExample.HomeoGroups.sum_not_hfpp_of_both
  h1 h2 h)
---
## Statement

If a disjoint sum $X \sqcup Y$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md), then at least one of $X$ or $Y$ does.

## Proof

If $f \in \operatorname{Homeo}(X)$ and $g \in \operatorname{Homeo}(Y)$ are both fixed-point-free, then $f \sqcup g \in \operatorname{Homeo}(X \sqcup Y)$ is fixed-point-free. $\blacksquare$
