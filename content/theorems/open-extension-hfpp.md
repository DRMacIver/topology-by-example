---
name: Every open extension has the homeomorphism fixed-point property
kind: transfer
operator: open-extension
clauses:
- - result.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.openExtension_hfpp
---
## Statement

Every open extension $X^*$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The adjoined point $p$ is the unique point whose singleton is closed in $X^*$, so every autohomeomorphism of $X^*$ fixes $p$. $\blacksquare$
