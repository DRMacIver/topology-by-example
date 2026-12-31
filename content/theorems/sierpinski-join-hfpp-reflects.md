---
name: A Sierpiński join reflects the homeomorphism fixed-point property to at least one summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.homeomorphism-fixed-point-property
  - arg1.homeomorphism-fixed-point-property
  - arg2.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_hfpp_of_both
lean_proof: "fun h ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)) Or.inl fun h1 ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty Y)) Or.inr fun h2 ↦ False.elim (TopologyByExample.HomeoGroups.sierpinskiJoin_not_hfpp_of_both h1 h2 h)"
---
## Statement

If $X \triangleleft Y$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md), then at least one of $X$ and $Y$ does.

## Proof

If $f \in \operatorname{Homeo}(X)$ and $g \in \operatorname{Homeo}(Y)$ are fixed-point-free, then the map acting as $f$ on $X$ and as $g$ on $Y$ is a fixed-point-free autohomeomorphism of $X \triangleleft Y$. $\blacksquare$
