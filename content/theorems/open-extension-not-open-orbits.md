---
name: Open extensions of nonempty spaces do not have open orbits
kind: transfer
operator: open-extension
conditions:
- arg1.nonempty
clauses:
- - ~result.open-orbits
- - ~result.homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.openExtension_not_openOrbits
lean_proof: ⟨TopologyByExample.HomeoGroups.openExtension_not_openOrbits, TopologyByExample.HomeoGroups.openExtension_not_homogeneous⟩
---
## Statement

For any nonempty space $X$, the open extension $X^*$ is neither [homogeneous](../properties/homogeneous.md) nor a space with [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Every autohomeomorphism fixes $p$, so the orbit of $p$ is the singleton $\{p\}$, whose only open superset in $X^*$ is the whole space. $\blacksquare$
