---
name: Every closed extension has the homeomorphism fixed-point property
kind: transfer
operator: closed-extension
clauses:
- - result.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_hfpp
---
## Statement

Every closed extension $X^+$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The adjoined point $p$ is the unique point whose singleton is open in $X^+$, so every autohomeomorphism of $X^+$ fixes $p$. $\blacksquare$
