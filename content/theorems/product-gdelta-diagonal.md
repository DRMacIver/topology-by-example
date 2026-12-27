---
name: Products preserve $G_\delta$-diagonals
kind: transfer
operator: product
clauses:
  - [~arg1.gdelta-diagonal, ~arg2.gdelta-diagonal, result.gdelta-diagonal]
lean_proof: >-
  TopologyByExample.gdeltaDiagonal_prod
status: lean
lean: TopologyByExample.gdeltaDiagonal_prod
---
## Statement

If $X$ and $Y$ each have a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md), so does the
[product](../operators/product.md) $X\times Y$.

## Proof

Take the maps from $(X\times Y)^2$ to $X^2$ and to $Y^2$ retaining
the two $X$ coordinates and the two $Y$ coordinates respectively.
The desired diagonal is the intersection of the preimages of $\Delta_X$
and $\Delta_Y$. Both preimages are $G_\delta$ by continuity. $\blacksquare$
