---
name: 'Local $G_\delta$-diagonals under submetacompactness'
kind: general
concerns:
  properties: [submetacompact, gdelta-diagonal]
status: lean
lean: TopologyByExample.HalfLineBridges.diagonal
---
## Statement

Let $X$ be [submetacompact](../properties/submetacompact.md).
If every point has a neighbourhood with a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md), then $X$ has
a $G_\delta$-diagonal.

## Proof

Take interiors of the given neighbourhoods. The diagonal of each
resulting open set $V$ is still a $G_\delta$ set in $V\times V$ by
restriction. It is therefore a $G_\delta$ set in $X\times X$, since
$V\times V$ is open. This diagonal is exactly
$$
\Delta_X\cap \pi_1^{-1}(V),
$$
where $\pi_1:X\times X\to X$ is the first projection.
Apply the [criterion over a submetacompact base](gdelta-submetacompact-base.md)
to $\pi_1$ and $\Delta_X$. $\blacksquare$
