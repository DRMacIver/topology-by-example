---
name: "A $G_\\delta$-diagonal gives $G_\\delta$ points"
kind: implication
hypotheses: [gdelta-diagonal]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.gdeltaPoints_of_gdeltaDiagonal
cross_ids:
  pi-base: [T000720]
---
## Statement

Every space with [a $G_\delta$-diagonal](../properties/gdelta-diagonal.md) has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix $x \in X$. The singleton $\{x\}$ is the inverse image of the diagonal under the continuous map $y \mapsto (y,x)$. Continuous inverse images preserve countable intersections of open sets. $\blacksquare$
