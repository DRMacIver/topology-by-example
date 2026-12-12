---
name: Totally disconnected spaces with open orbits and abelian homeomorphism group are discrete
kind: implication
hypotheses: [abelian-homeomorphism-group, open-orbits, totally-disconnected]
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.discrete_of_abelian_openOrbits_totallyDisconnected
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) space
with [open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [discrete](../properties/discrete.md).

## Proof

Each orbit is clopen since the other orbits are open. It is homogeneous
by restriction of the homeomorphisms of the space, and its homeomorphism
group is abelian since every homeomorphism of the orbit extends by the
identity elsewhere. Thus each orbit is
[uniquely homogeneous](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md).

A connected orbit is a singleton by total disconnectedness. A disconnected
orbit is [discrete](uniquely-homogeneous-not-connected-implies-discrete.md)
by unique homogeneity. Thus the orbits form an open cover by discrete
subspaces. $\blacksquare$
