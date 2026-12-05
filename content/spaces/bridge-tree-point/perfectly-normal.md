---
value: true
status: lean
lean: TopologyByExample.BridgeProfiles.Point.perfectlyNormalSpace
---
## Proof

The one-point starting space is normal, so continuous real separators of disjoint
closed sets extend in order of depth across each bridge by Tietze extension. To see that every
open set $O$ is a countable union of closed sets, first take its trace on the starting space and
its trace on the closed discrete set of all $a_n$. In each bridge the ordinary points over $O$
form an open subset of a perfectly normal space. Write it as a countable union of closed sets.
For each fixed index, their union over all parents is closed in the tree because its pullback to any
bridge is a closed set together with at most its lower endpoint. The resulting countable
family covers the remaining points of $O$. $\blacksquare$
