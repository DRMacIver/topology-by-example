---
name: Paths in thin level cones
kind: transfer
operator: thin-level-cone
clauses:
  - [~arg1.totally-path-disconnected, result.totally-path-disconnected]
  - [~result.totally-path-disconnected, arg1.totally-path-disconnected]
status: lean
lean: TopologyByExample.LevelCone.totallyPathDisconnectedSpace_iff
lean_proof: "⟨(TopologyByExample.LevelCone.totallyPathDisconnectedSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).2, (TopologyByExample.LevelCone.totallyPathDisconnectedSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).1⟩"
---
## Statement

The [thin level cone](../operators/thin-level-cone.md) over $X$ is [totally path disconnected](../properties/totally-path-disconnected.md) if and only if $X$ is.

## Proof

The cone contains the copies $X\times\{y\}$ of $X$. So if it is totally path disconnected, then $X$ is.

Conversely, let $\gamma$ be a path in $\Lambda(X)$. As in the proof that the cone is [not path connected](thin-level-cone-local-connectedness.md), it either stays at the apex or lies in $X\times\{y\}$ for one $y$. In the second case it is a path in a copy of $X$, and it is constant if $X$ is totally path disconnected. $\blacksquare$
