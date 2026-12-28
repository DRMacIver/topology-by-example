---
name: 'The $G_\delta$-diagonal in an integer trace extension'
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.MooreTraces.Data.diagonal_iff
---
## Statement

An [integer trace extension](../families/moore-trace-extensions/index.md)
$Y$ of $X$ has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
if and only if $X$ does.

## Proof

*From $X$ to $Y$.* Write $\Delta_X=\bigcap_n U_n$ with each
$U_n$ open in $X^2$. The sets $Y^2\setminus(X^2\setminus U_n)$
are open because $X$ is [closed](../families/moore-trace-extensions/results/embedding.md).
Intersect them, and then intersect with the open sets
$$
 \{(n,n)\}\cup(Y\setminus\{n\})^2,\qquad n\in\mathbb N.
$$
Each added singleton is clopen. These extra sets remove all
unequal pairs involving an integer, leaving exactly $\Delta_Y$.

*From $Y$ to $X$.* Restrict the diagonal to $X^2$. $\blacksquare$
