---
name: Hausdorff continuous images of compact perfectly normal spaces
kind: general
status: lean
lean: TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_image
concerns:
  properties: [compact, perfectly-normal, t2]
---
## Statement

A Hausdorff continuous image of a compact perfectly normal space is perfectly
normal.

## Proof

Let $f:X\to Y$ be the continuous surjection. For an open subset $U$ of $Y$,
write its open preimage as a countable union of compact subsets of $X$.
Their images are compact and hence closed in $Y$, and their union is $U$.
Every closed subset of $Y$ is therefore a $G_\delta$. Compactness and the
Hausdorff property give normality. $\blacksquare$
