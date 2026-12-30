---
name: 'Local $G_\delta$ sets in a submetacompact space'
kind: general
concerns:
  properties: [submetacompact, gdelta-space]
status: lean
lean: TopologyByExample.HalfLineBridges.gdelta
---
## Statement

Let $A$ be a subset of a [submetacompact](../properties/submetacompact.md)
space $X$. Suppose each point has an open neighbourhood $U$ in which
$A\cap U$ is a $G_\delta$ set. Then $A$ is a $G_\delta$ set in $X$.

## Proof

Since $U$ is open, every set open in $U$ is open in $X$. Thus $A\cap U$
is a $G_\delta$ set in $X$. Apply the
[criterion over a submetacompact base](gdelta-submetacompact-base.md)
to the identity of $X$. $\blacksquare$
