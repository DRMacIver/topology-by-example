---
name: Disconnected strongly 2-homogeneous spaces are totally separated
kind: implication
hypotheses:
- strongly-2-homogeneous
- ~connected
conclusion: totally-separated
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated
---
## Statement

Every [disconnected](../properties/connected.md) [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) space is [totally separated](../properties/totally-separated.md).

## Proof

A disconnection gives a nonempty proper clopen set $U$ with $a \in U$ and $b \notin U$. For any distinct $x, y \in X$, strong 2-homogeneity maps $(a, b)$ to $(x, y)$ via an autohomeomorphism $h$, and $h(U)$ is a clopen set separating $x$ from $y$. $\blacksquare$
