---
name: Countable products preserve $G_\delta$-diagonals
kind: general
concerns: {properties: [gdelta-diagonal]}
status: lean
lean: TopologyByExample.gdeltaDiagonal_pi
---
## Statement

If each factor of a countable product has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md), so does the product.

## Proof

For each index $i$, send each pair of points in $\prod_i X_i$ to
its pair of $i$th coordinates. The preimage of $\Delta_{X_i}$ under
this continuous map is $G_\delta$. The desired diagonal is the countable
intersection of these preimages. $\blacksquare$
