---
name: Countable type under proper maps
kind: general
concerns:
  properties: [countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.preimage
---
## Statement

Let $f\colon X\to Y$ be a continuous closed map with compact fibres.
If $Y$ is [of countable type](../properties/countable-type.md), then so is $X$.

## Proof

For a compact $L\subseteq Y$, its preimage is compact.
Indeed, for each $y\in L$ finitely many members of an open cover of
$f^{-1}(L)$ cover the fibre over $y$. Their union contains the preimage
of a neighbourhood of $y$ since $f$ is closed. Finitely many such
neighbourhoods cover $L$. Moreover if $W$ is open and contains $f^{-1}(L)$,
then $Y\setminus f[X\setminus W]$ is an open neighbourhood of $L$
whose preimage lies in $W$. Thus a countable outer base at $L$
pulls back to one at $f^{-1}(L)$.

For compact $K\subseteq X$ choose $L$ of countable character
containing the compact set $f[K]$. Then $K\subseteq f^{-1}(L)$. $\blacksquare$
