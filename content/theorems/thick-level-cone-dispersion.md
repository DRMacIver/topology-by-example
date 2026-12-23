---
name: Dispersion in thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.biconnected, arg1.totally-disconnected]
  - [~result.has-countable-dispersion-set, arg1.totally-disconnected]
status: lean
lean: TopologyByExample.ThickLevels.hasCountableDispersionSet_cone_iff
lean_proof: "⟨fun h ↦ by have := h; exact TopologyByExample.LevelCone.hasDispersionPoint (L := TopologyByExample.ThickLevels) (X := X), fun h ↦ by have := h; exact TopologyByExample.LevelCone.totallyDisconnectedSpace_of_biconnectedSpace (L := TopologyByExample.ThickLevels) (X := X), TopologyByExample.ThickLevels.hasCountableDispersionSet_cone_iff.1⟩"
---
## Statement

If $X$ is [totally disconnected](../properties/totally-disconnected.md), then the apex is a [dispersion point](../properties/has-dispersion-point.md) of the [thick level cone](../operators/thick-level-cone.md) $\Lambda^+(X)$. If $\Lambda^+(X)$ is [biconnected](../properties/biconnected.md), then $X$ is totally disconnected. The space $X$ is also totally disconnected if $\Lambda^+(X)$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

The complement $X\times S^+$ of the apex is totally disconnected if $X$ is, because $S^+$ is totally disconnected. Since the cone is [connected](thick-level-cone-strongly-connected.md), the apex is then a dispersion point.

If $X$ is not totally disconnected, it has a connected subset $C$ with more than one point. For distinct $y,z\in S^+$ the sets $C\times\{y\}$ and $C\times\{z\}$ are disjoint and connected, and each has more than one point. So $\Lambda^+(X)$ is not biconnected, because [of two disjoint connected subsets of a biconnected space one has at most one point](disjoint-connected-subsets-of-biconnected.md).

Finally, let $D$ be a countable dispersion set of $\Lambda^+(X)$. The set $S^+$ is uncountable. So there is a $y\in S^+$ such that $X\times\{y\}$ is disjoint from $D$, and this copy of $X$ is totally disconnected. $\blacksquare$
