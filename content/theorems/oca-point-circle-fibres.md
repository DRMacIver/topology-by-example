---
name: 'Under $\mathsf{OCA}$ a map with point or circle fibres constant on paths is constant'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.Crossing.constant_of_point_or_circle
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, connected, metrizable, path-connected]
  spaces: [circle]
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[perfectly normal](../properties/perfectly-normal.md) space
which is also nonempty and [connected](../properties/connected.md), and $p:X\to Y$
a continuous map to a [metrizable](../properties/metrizable.md) space. Suppose each fibre is empty,
a singleton or homeomorphic to the [unit circle](../spaces/circle/index.md).
If $p$ identifies the endpoints of every path in $X$, then $p$ is constant.

## Proof

On every circular fibre mark the points corresponding to
[rational real parts](circle-rational-real-parts.md) under a chosen
homeomorphism. The marks form a countable set meeting every
nondegenerate subcontinuum. No marks are needed on the other fibres.
The [countable transversal criterion](oca-countable-transversal-fibres.md)
makes $X$ locally path connected. Its path components are open, so
connectedness makes $X$ [path connected](../properties/path-connected.md).
The endpoint condition therefore identifies the images of all points. $\blacksquare$
