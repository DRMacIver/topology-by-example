---
name: Thick level cones are neither locally connected nor path connected
kind: transfer
operator: thick-level-cone
clauses:
  - [~result.locally-connected]
  - [~result.path-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.LevelCone.not_locallyConnectedSpace
lean_proof: "⟨TopologyByExample.LevelCone.not_locallyConnectedSpace (L := TopologyByExample.ThickLevels) (X := X), TopologyByExample.LevelCone.not_pathPreconnectedSpace (L := TopologyByExample.ThickLevels) (X := X)⟩"
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) over a nonempty space is neither [locally connected](../properties/locally-connected.md) nor [path connected](../properties/path-connected.md).

## Proof

If $\Lambda^+(X)$ is locally connected, so is its open subspace $X\times S^+$ and the image $S^+$ of this subspace under the open projection. But $S^+$ is totally disconnected, so it is then [discrete](locally-connected-totally-disconnected-implies-discrete.md). This is false, since $S^+$ has no isolated point.

Let $P$ be a one-point space. Mapping $(x,y)$ to $y$ and the apex to the apex gives a continuous map $\Lambda^+(X)\to \Lambda^+(P)$. The space $\Lambda^+(P)$ is Hausdorff, and the apex is a [dispersion point](thick-level-cone-dispersion.md) of it. So it is [totally path disconnected](t1-dispersion-point-implies-totally-path-disconnected.md), and the composition of this map with a path in $\Lambda^+(X)$ is constant. Hence a path in $\Lambda^+(X)$ either stays at the apex or lies in $X\times\{y\}$ for one $y$. In particular no path joins the apex to another point, and there are other points because $X$ is nonempty. $\blacksquare$
