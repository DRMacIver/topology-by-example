---
name: "First-countable T₁ spaces have $G_\\delta$ points"
kind: implication
hypotheses: [first-countable, t1]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.gdeltaPoints_of_firstCountable
cross_ids:
  pi-base: [T000501]
---
## Statement

Every [first-countable](../properties/first-countable.md) [T₁](../properties/t1.md) space has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix a countable base of open neighbourhoods at $x$. For each $y \ne x$, the complement of $\{y\}$ is a neighbourhood of $x$ and so contains a member of the base. The intersection of the base is therefore $\{x\}$. $\blacksquare$
