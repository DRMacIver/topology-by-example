---
name: Closed extensions of nonempty spaces do not have open orbits
kind: transfer
operator: closed-extension
conditions:
- arg1.nonempty
clauses:
- - ~result.open-orbits
- - ~result.homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_not_openOrbits
lean_proof: ⟨TopologyByExample.HomeoGroups.closedExtension_not_openOrbits, TopologyByExample.HomeoGroups.closedExtension_not_homogeneous⟩
---
## Statement

For any nonempty space $X$, the closed extension $X^+$ is neither [homogeneous](../properties/homogeneous.md) nor a space with [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Every autohomeomorphism of $X^+$ fixes the adjoined point $p$, so $X^+$ is not homogeneous when $X$ is nonempty; because $X^+$ is connected, it cannot have open orbits either. $\blacksquare$
