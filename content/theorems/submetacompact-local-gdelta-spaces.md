---
name: 'Local $G_\delta$ spaces under submetacompactness'
kind: general
concerns:
  properties: [submetacompact, gdelta-space]
status: lean
lean: TopologyByExample.HalfLineBridges.gdelta_space
---
## Statement

Let $X$ be [submetacompact](../properties/submetacompact.md).
If each point has a neighbourhood that is a [$G_\delta$ space](../properties/gdelta-space.md),
then $X$ is a $G_\delta$ space.

## Proof

Let $F$ be closed in $X$. In each given neighbourhood $U$, the closed
set $F\cap U$ is a countable intersection of relatively open sets.
Restricting to the interior of $U$ gives the same conclusion there.
Thus $F$ is [locally a $G_\delta$ set](submetacompact-local-gdelta-sets.md),
so it is a $G_\delta$ set in $X$. $\blacksquare$
