---
value: false
status: lean
lean: TopologyByExample.BingExampleG.not_metacompactSpace
---
## Proof

Let $\mathcal U$ consist of all open sets meeting the principal set $M$ in
at most one point. It covers the space: the cylinder at coordinate $\{r\}$
contains just $x_r$ among the principal points, and every nonprincipal point
is isolated.

Suppose $\mathcal V$ were a point-finite open refinement. Choose $V_r\in\mathcal V$
containing $x_r$. These sets are distinct for distinct labels. Inside each $V_r$
choose a finite-coordinate cylinder $C_r$ about $x_r$. By
[finite-coordinate compatibility](results/compatible-cylinders.md), infinitely
many $C_r$ have a common point. That point lies in infinitely many distinct
members $V_r$, a contradiction. $\blacksquare$
