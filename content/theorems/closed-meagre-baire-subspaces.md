---
name: 'When meagre sets are closed all subspaces are Baire'
kind: general
concerns:
  properties: [baire, completely-baire, nodec]
status: lean
lean: TopologyByExample.MeasureInterval.hereditary_of_closed_meagre
---
## Statement

Suppose every meagre subset of $X$ is closed. Then every subspace
$Y$ of $X$ is [Baire](../properties/baire.md).

## Proof

A nowhere dense set in $Y$ is nowhere dense in $X$. Otherwise an
open set of $X$ inside its closure would meet it and so would meet
$Y$ in a nonempty relatively open subset of its relative closure.
Thus every meagre subset $M$ of $Y$ is meagre in $X$, and every
subset of $M$ is closed in $X$ and in $Y$.

If $M$ contained a nonempty relatively open set $U$, choose
$x\in U$. The set $U\setminus(M\setminus\{x\})=\{x\}$ is open
in $Y$, so no nowhere dense set of $Y$ contains $x$. This
contradicts meagreness of $M$ in $Y$. $\blacksquare$
