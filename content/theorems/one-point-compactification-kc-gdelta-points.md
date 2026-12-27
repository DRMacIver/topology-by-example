---
name: "Countable pseudocharacter at infinity in KC spaces"
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.kc-space, ~arg1.gdelta-points, ~arg1.sigma-compact, result.gdelta-points]
  - [~arg1.kc-space, ~result.gdelta-points, arg1.gdelta-points]
  - [~arg1.kc-space, ~result.gdelta-points, arg1.sigma-compact]
status: lean
lean: TopologyByExample.Cardinals.onePoint_gdeltaPoints
lean_proof: "⟨fun _ h k ↦ TopologyByExample.Cardinals.onePoint_gdeltaPoints.mpr ⟨h, k⟩, fun _ h ↦ (TopologyByExample.Cardinals.onePoint_gdeltaPoints.mp h).1, fun _ h ↦ (TopologyByExample.Cardinals.onePoint_gdeltaPoints.mp h).2⟩"
---
## Statement

For a [KC](../properties/kc-space.md) space $X$, every point of the
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ is a [$G_\delta$](../properties/gdelta-points.md) if and only if
every point of $X$ is a $G_\delta$ and $X$ is
[$\sigma$-compact](../properties/sigma-compact.md).

## Proof

Since $X$ is open in $X^*$, the $G_\delta$ condition at old points
is unchanged. The singleton at infinity is a countable intersection of
open sets exactly when their complements cover $X$. These complements
are precisely the closed compact subsets of $X$, and every compact
subset of $X$ is closed. $\blacksquare$
