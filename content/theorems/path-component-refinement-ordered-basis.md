---
name: An ordered basis for the refined path components of a locally orderable space
kind: general
concerns:
  properties: [locally-orderable, locally-path-connected, path-connected, linearly-orderable]
status: lean
lean: TopologyByExample.LocalOrderCover.orderedBasis_layer
---
## Statement

For a [locally orderable](../properties/locally-orderable.md) space
$X$, every [refined path component](path-component-refinement.md)
$P^*$ has a basis of open [path-connected](../properties/path-connected.md)
[linearly orderable](../properties/linearly-orderable.md) sets.

## Proof

At $y\in P^*$ take an open neighbourhood $U$ of $y$ in $X$, shrinking
it inside an orderable neighbourhood $W$. The path component $C$ of
$y$ in $U$ is open in $P^*$. As a connected subspace of the ordered
space $W$ it is convex, so its original subspace topology is the order
topology of the restricted order.

A path-connected ordered space is locally path connected. The map
$C\to P^*$ is therefore continuous by the continuity criterion for the
refinement. The inclusion in $X$ is continuous too, so the two
topologies on $C$ coincide. $\blacksquare$
