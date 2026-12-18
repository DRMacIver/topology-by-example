---
value: false
status: lean
lean: TopologyByExample.RayTip.not_pathConnected
---
Every connected set containing $v_0$ and $p$ contains each $e_n$.
Indeed, on deleting $e_n$ we have two disjoint open sets covering
the remainder. One consists of the vertices through $v_n$ and the
edges of index less than $n$. The other consists of $p$ and all
vertices and edges of index greater than $n$.

The image of a path joining these points would thus contain all the
edges. They form an infinite closed discrete set by the
[neighbourhood description](limit-point-compact.md), contradicting
compactness of the image. $\blacksquare$
