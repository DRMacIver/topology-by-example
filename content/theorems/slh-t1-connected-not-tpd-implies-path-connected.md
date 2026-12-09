---
name: Connected T1 strongly locally homogeneous spaces with nonconstant paths are
  path connected
kind: implication
hypotheses:
- strongly-locally-homogeneous
- t1
- connected
- ~totally-path-disconnected
conclusion: path-connected
status: lean
lean: TopologyByExample.HomeoGroups.slh_t1_connected_not_totallyPathDisconnected_pathPreconnected
---
## Statement

Every [connected](../properties/connected.md) [$T_1$](../properties/t1.md) [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) space that is not [totally path disconnected](../properties/totally-path-disconnected.md) is [path connected](../properties/path-connected.md).

## Proof

A nonconstant path provides two distinct points in the same path component. Using $T_1$ separation and strong local homogeneity, every point of that path component has an open neighbourhood moved into the component by autohomeomorphisms fixing a second point of the path, so every path component is open; connectedness then forces a single path component. $\blacksquare$
