---
name: Local paths between functions with vector values
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.real-tvs-topology, result.locally-path-connected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.locallyPathConnected_of_realVectorTopology
---
## Statement

For every space $X$ and every [real topological vector space](../properties/real-tvs-topology.md)
$Y$, the space $C_p(X,Y)$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

The [pointwise operations](pointwise-function-space-real-tvs-topology.md)
make $C_p(X,Y)$ a real topological vector space. Fix $f$ in an open
set $U$. The continuous map
$$
   (t,g)\longmapsto f+t(g-f)
$$
takes $[0,1]\times\{f\}$ into $U$. By compactness of $[0,1]$ it takes
$[0,1]\times V$ into $U$ for some neighbourhood $V$ of $f$. Thus the
path component of $f$ in $U$ contains $V$ and is a path connected
neighbourhood of $f$ inside $U$. $\blacksquare$
