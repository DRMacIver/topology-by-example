---
value: true
status: lean
lean: TopologyByExample.MediumCluster10.manyChainsTop_locallyPathConnectedSpace
---
## Proof

Every non-empty open set $V$ is upward-closed and therefore contains the top point $\top$. For any $y \in V$, the map $\gamma : [0, 1] \to V$ sending $1$ to $y$ and $[0, 1)$ to $\top$ is continuous (the preimage of any open set $W$ is $[0, 1]$ if $y \in W$, $[0, 1)$ if $\top \in W \not\ni y$, and $\emptyset$ otherwise). Thus every non-empty open set is path-connected, so the space is locally path-connected. $\blacksquare$
