---
name: "Perfectly normal T₁ spaces have $G_\\delta$ points"
kind: implication
hypotheses: [perfectly-normal, t1]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.gdeltaPoints_of_perfectlyNormal
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md) [T₁](../properties/t1.md) space has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Each singleton is closed by the T₁ axiom, and every closed set is a $G_\delta$ by perfect normality. $\blacksquare$
