---
name: "Locally countable T₁ spaces have $G_\\delta$ points"
kind: implication
hypotheses: [locally-countable, t1]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.gdeltaPoints_of_locallyCountable
cross_ids:
  pi-base: [T000790]
---
## Statement

Every [locally countable](../properties/locally-countable.md) [T₁](../properties/t1.md) space has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Choose a countable open neighbourhood $U$ of $x$. Intersecting $U$ with the open sets $X \setminus \{y\}$ for $y \in U \setminus \{x\}$ leaves exactly $\{x\}$. $\blacksquare$
