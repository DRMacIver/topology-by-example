---
name: "$G_\\delta$ points imply the T₁ axiom"
kind: implication
hypotheses: [gdelta-points]
conclusion: t1
status: lean
lean: TopologyByExample.t1Space_of_gdeltaPoints
cross_ids:
  pi-base: [T000500]
---
## Statement

Every space with [$G_\delta$ points](../properties/gdelta-points.md) is [T₁](../properties/t1.md).

## Proof

For distinct $x,y$, express $\{x\}$ as an intersection of open sets. Some member of the intersection contains $x$ and misses $y$. $\blacksquare$
