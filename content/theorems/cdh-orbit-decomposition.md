---
name: Orbit decomposition of second-countable countable dense homogeneous spaces
kind: general
concerns:
  properties: [second-countable, countable-dense-homogeneous, homogeneous, open-orbits]
status: lean
lean: TopologyByExample.CdhOrbits.decomposition
---
## Statement

A [second-countable](../properties/second-countable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space $X$ has at most countably many homeomorphism orbits. Each orbit is a clopen [homogeneous](../properties/homogeneous.md) countable dense homogeneous subspace.

## Proof

The [orbits are open](second-countable-cdh-implies-open-orbits.md), so each has open complement and meets a fixed countable dense set. Given two points of an orbit $O$, some homeomorphism of $X$ takes the first to the second. Its restriction to $O$ witnesses homogeneity there.

Let $A$ and $B$ be countable dense subsets of $O$. Choose a countable dense subset $C$ of the second-countable subspace $X \setminus O$. Both $A \cup C$ and $B \cup C$ are countable and dense in $X$. A homeomorphism carrying the former onto the latter preserves $O$ setwise, so its restriction to $O$ carries $A$ onto $B$. $\blacksquare$
