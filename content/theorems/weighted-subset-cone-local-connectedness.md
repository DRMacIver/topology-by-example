---
name: Failure of local connectedness in weighted subset cones
kind: general
concerns:
  properties: [compact, connected, metrizable, totally-path-disconnected, locally-connected]
status: lean
lean: TopologyByExample.WeightedSubsetCone.not_locallyConnected
---
## Statement

Let $C$ be a nondegenerate compact connected
[totally path disconnected](../properties/totally-path-disconnected.md)
metric space with a point $p$. If $m\le0$, the
[weighted subset cone](weighted-subset-cone.md) $X_m$ is not locally
connected.

## Proof

In the open complement of the apex every path has
[constant support](weighted-sets-paths.md), since the supports vary
continuously and all are admissible at height one. Yet every
neighbourhood of $\sigma(0)$ contains a point below the apex with
[a different support](weighted-subset-cone-rays.md). Thus no path
connected neighbourhood of $\sigma(0)$ lies in that open complement.
As $X_m$ is compact metric, local connectedness would imply
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
$\blacksquare$
