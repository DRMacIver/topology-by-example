---
value: false
status: lean
lean: TopologyByExample.BingExampleG.not_metaLindelof
---
## Proof

Cover the space by the open sets containing at most one principal
point. The positive cylinder at $\{r\}$ contains just one principal
point, $x_r$, and all other points of the space outside the principal
set are isolated.

Given an open refinement covering the space, choose a member $V_r$
containing $x_r$ for every $r\in\mathbb R$. These sets are distinct.
Take a finite set $F_r$ of coordinates with
$C(x_r,F_r)\subseteq V_r$.

In [Bing's Example H](../bing-example-h/index.md) use the spikes with
these same finite coordinate sets and height zero. Some point $y$
[belongs to uncountably many of them](../bing-example-h/results/uncountable-spikes.md).
For every such $r$ the function $A\mapsto y(A)\bmod 2$ agrees with
$x_r$ on $F_r$. This single binary function lies in uncountably many
of the $V_r$, so the refinement is not point-countable. $\blacksquare$
