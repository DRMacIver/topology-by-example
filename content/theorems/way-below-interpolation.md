---
name: 'Interpolation in a core-compact space'
kind: general
concerns:
  properties: [core-compact]
status: lean
lean: TopologyByExample.CoreCompactSpace.interpolate
---
## Statement

In a [core-compact](../properties/core-compact.md) space, if
$U$ is open and [$V\ll U$](way-below-countable-chain-lindelof.md),
there is an open set $W$ with $V\ll W\ll U$.

## Proof

For each $x\in U$ choose open sets $A_x,B_x$ with $x\in A_x$
and $A_x\ll B_x\ll U$, using core-compactness twice. Select
finitely many of the $A_x$ covering $V$ and let $W$ be the union
of the corresponding $B_x$. To cover $V$ from an open cover of
$W$, take finitely many members for each selected $A_x$. Similarly
an open cover of $U$ gives finitely many members for each selected
$B_x$, so $W\ll U$. $\blacksquare$
