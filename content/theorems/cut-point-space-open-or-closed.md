---
name: 'Every point of a cut-point space is open or closed'
kind: general
concerns:
  properties: [cut-point-space]
status: lean
lean: TopologyByExample.CutPointSpace.open_or_closed
---
## Statement

In a [cut-point space](../properties/cut-point-space.md) every singleton
is open or closed.

## Proof

Fix $p\in X$. Choose open sets $U,V$ of $X$ whose traces separate
$X\setminus\{p\}$. If $U$ and $V$ meet, their intersection is $\{p\}$.
Otherwise they cannot cover the connected space $X$, so their union is
$X\setminus\{p\}$. $\blacksquare$
