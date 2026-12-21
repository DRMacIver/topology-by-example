---
value: true
status: lean
lean: TopologyByExample.CircleTower.pathConnected
lean_proof: "TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.CircleTower.pathConnected)"
---
For each integer $n\ge 0$ let $T_n$ consist of the circles at
indices at most $n$. The map
$$
(i,z)\longmapsto (n,z^{2^{n-i}})
$$
retracts $T_n$ continuously onto its last circle. Indeed the
inverse image of an open arc satisfies the trace conditions.
Every neighbourhood of the image of a point contains the point
itself. The homotopy that leaves all points fixed until the last
instant and then applies this retraction is therefore continuous.
Each $T_n$ is path connected and any two points lie in some $T_n$. $\blacksquare$
