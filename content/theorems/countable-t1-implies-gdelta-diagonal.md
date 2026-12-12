---
name: "Countable T₁ spaces have a $G_\\delta$-diagonal"
kind: implication
hypotheses: [countable, t1]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.gdeltaDiagonal_of_countable
cross_ids:
  pi-base: [T000718]
---
## Statement

Every [countable](../properties/countable.md) [T₁](../properties/t1.md) space has [a $G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

The square of the space is again countable and T₁. The complement of its diagonal is therefore a countable union of closed singletons. $\blacksquare$
