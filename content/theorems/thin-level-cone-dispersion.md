---
name: Dispersion in thin level cones
kind: transfer
operator: thin-level-cone
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.biconnected, arg1.totally-disconnected]
  - [~arg1.has-countable-dispersion-set, result.has-countable-dispersion-set]
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.LevelCone.hasCountableDispersionSet_iff
lean_proof: "⟨fun h ↦ by have := h; exact TopologyByExample.LevelCone.hasDispersionPoint (L := TopologyByExample.ThinLevels) (X := X), fun h ↦ by have := h; exact TopologyByExample.LevelCone.totallyDisconnectedSpace_of_biconnectedSpace (L := TopologyByExample.ThinLevels) (X := X), (TopologyByExample.LevelCone.hasCountableDispersionSet_iff (L := TopologyByExample.ThinLevels) (X := X)).2, (TopologyByExample.LevelCone.hasCountableDispersionSet_iff (L := TopologyByExample.ThinLevels) (X := X)).1⟩"
---
## Statement

If $X$ is [totally disconnected](../properties/totally-disconnected.md), then the apex is a [dispersion point](../properties/has-dispersion-point.md) of the [thin level cone](../operators/thin-level-cone.md) $\Lambda(X)$. If $\Lambda(X)$ is [biconnected](../properties/biconnected.md), then $X$ is totally disconnected. The cone has a [countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if $X$ has one.

## Proof

The complement $X\times S$ of the apex is totally disconnected if $X$ is, because $S$ is totally disconnected. Since the cone is [connected](thin-level-cone-strongly-connected.md), the apex is then a dispersion point.

If $X$ is not totally disconnected, it has a connected subset $C$ with more than one point. For distinct $y,z\in S$ the sets $C\times\{y\}$ and $C\times\{z\}$ are disjoint and connected, and each has more than one point. So $\Lambda(X)$ is not biconnected, because [of two disjoint connected subsets of a biconnected space one has at most one point](disjoint-connected-subsets-of-biconnected.md).

A countable dispersion set of the cone meets a copy $X\times\{y\}$ of $X$ in a countable dispersion set of this copy. Conversely, let $D$ be a countable dispersion set of $X$. Then $D\times S$ with the apex is a countable set, since $S$ is countable. A connected set disjoint from it is contained in $(X\setminus D)\times S$, and its two projections are connected sets in $X\setminus D$ and in $S$. So both have at most one point. $\blacksquare$
