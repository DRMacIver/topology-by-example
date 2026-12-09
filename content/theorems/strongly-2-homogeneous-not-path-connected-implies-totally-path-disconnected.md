---
name: Non-path-connected strongly 2-homogeneous spaces are totally path disconnected
kind: implication
hypotheses:
- strongly-2-homogeneous
- ~path-connected
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_pathPreconnected_totallyPathDisconnected
---
## Statement

Every [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) space that is not [path connected](../properties/path-connected.md) is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

If two distinct points $x \ne y$ were joined by a path, then strong 2-homogeneity would carry that path to a path joining any other pair of distinct points, making the space path connected. $\blacksquare$
