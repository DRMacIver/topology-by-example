---
name: Connected spaces with open homeomorphism orbits are homogeneous
kind: implication
hypotheses:
- open-orbits
- connected
conclusion: homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous
---
## Statement

Every [connected](../properties/connected.md) space with [open homeomorphism orbits](../properties/open-orbits.md) is [homogeneous](../properties/homogeneous.md).

## Proof

Since orbits partition the space and every orbit is open, the complement of each orbit is a union of open orbits and hence also open; connectedness therefore forces every nonempty orbit to be the whole space. $\blacksquare$
