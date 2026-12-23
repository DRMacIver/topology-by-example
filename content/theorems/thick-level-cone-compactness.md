---
name: Compactness properties fail in thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.t2, ~result.countably-compact]
  - [~result.sequentially-discrete]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.LevelCone.not_countablyCompactSpace
lean_proof: "⟨fun h ↦ by have := h; exact TopologyByExample.LevelCone.not_countablyCompactSpace (L := TopologyByExample.ThickLevels) (X := X), TopologyByExample.LevelCone.not_sequentiallyDiscreteSpace (L := TopologyByExample.ThickLevels) (X := X)⟩"
---
## Statement

Let $X$ be a nonempty space. The [thick level cone](../operators/thick-level-cone.md) over $X$ is not [sequentially discrete](../properties/sequentially-discrete.md), and if $X$ is [Hausdorff](../properties/t2.md), it is not [countably compact](../properties/countably-compact.md).

## Proof

Let $x\in X$, and choose $y_n\in S^+$ of level $2n$ for each $n$. The points $(x,y_n)$ converge to the apex and are different from it.

Now let $X$ be Hausdorff. The set $\{\infty\}\cup(\{x\}\times S^+)$ is closed in $\Lambda^+(X)$, and it is a copy of the cone $\Lambda^+(P)$ over a one-point space $P$. This cone is [Hausdorff](thick-level-cone-separation.md) and [second countable](thick-level-cone-bases.md). If $\Lambda^+(X)$ is countably compact, then so is $\Lambda^+(P)$, and hence it is [compact](lindelof-countably-compact-implies-compact.md), as a second-countable space is Lindelöf. A compact Hausdorff space is regular, but $\Lambda^+(P)$ is [not regular](thick-level-cone-not-regular.md). $\blacksquare$
