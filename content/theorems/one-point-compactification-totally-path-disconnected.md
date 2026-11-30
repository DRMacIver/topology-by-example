---
name: If a one-point compactification is totally path disconnected, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.totally-path-disconnected, arg1.totally-path-disconnected]
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.totallyPathDisconnectedSpace_of_onePoint"
---
## Statement

If $X^*$ is [totally path disconnected](../properties/totally-path-disconnected.md), then so is
$X$.

## Proof

The inclusion of $X$ in $X^*$ is continuous and injective. If $x, y \in X$ are joined by a path
$\gamma$ in $X$, then $\gamma$ followed by the inclusion is a path in $X^*$ joining $x$ and $y$, so
$x = y$. $\blacksquare$
