---
value: true
status: lean
lean: TopologyByExample.LineBridges.BridgedEarring.arcs
---
## Proof

We join any two distinct points by a path inside a Hausdorff
subspace. Then the
[Hausdorff path theorem](../../theorems/hausdorff-path-contains-arc.md)
gives an embedded arc. Two ordinary points can be joined within
the [earring itself](../hawaiian-earring/path-connected.md).

Each bridge has two routes to the common point $o$. If it joins
$z_i(s)$ to $z_j(t)$, travel from the bridge along either
$$
z_i((-\infty,s)) \qquad\text{or}\qquad z_j((t,\infty)).
$$
The finite end converges to the bridge on the chosen side, and
the infinite end converges to $o$ in the one-point compactification.
Each route omits both marks.

For two bridges, their unordered pairs of circles differ by the
[choice of marks](index.md). At each bridge take the route
along a circle absent from the other pair. Join the two routes
at $o$. Their union contains neither mark of either bridge,
so is [Hausdorff](../../theorems/line-bridges-hausdorff-subspaces.md).

For a bridge and an ordinary point $y\ne o$, take the route
from the bridge on a circle different from the one containing
$y$. Join $y$ to $o$ along its own circle, avoiding the bridge's
mark on that circle if possible. If $y$ is that mark, use the
side opposite to the one used by the bridge. The union is again
Hausdorff by the same test. When $y=o$ either route from the
bridge suffices. $\blacksquare$
