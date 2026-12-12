---
name: "Submetrizable spaces have a $G_\\delta$-diagonal"
kind: implication
hypotheses: [submetrizable]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.gdeltaDiagonal_of_submetrizable
cross_ids:
  pi-base: [T000520]
---
## Statement

Every [submetrizable](../properties/submetrizable.md) space has [a $G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

Choose a metric $d$ giving a coarser topology on $X$. The sets $\{(x,y) : d(x,y) < 1/n\}$ for positive integers $n$ are open in the product of the metric topologies and hence also in the given product topology. Their intersection is the diagonal. $\blacksquare$
