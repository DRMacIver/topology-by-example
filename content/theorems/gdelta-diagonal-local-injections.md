---
name: Pulling back a Gδ diagonal along a locally injective map
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.gdeltaDiagonal_of_local_injection
---
## Statement

Suppose $f\colon X\to Y$ is continuous and every point of $X$ has
an open neighbourhood on which $f$ is injective. If $Y$ has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md), so does $X$.

## Proof

Choose such a neighbourhood $U_x$ of each $x\in X$. Then
$$
\Delta_X=\left(\bigcup_{x\in X}U_x\times U_x\right)
\cap (f\times f)^{-1}(\Delta_Y).
$$
The union is open and the preimage is a $G_\delta$ by continuity.
$\blacksquare$
