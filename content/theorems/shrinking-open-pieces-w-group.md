---
name: Gluing cozero bases along a shrinking
kind: general
concerns: {properties: [t0, perfectly-normal, point-countable-base, embeds-in-w-group]}
status: lean
lean: TopologyByExample.EmbedsInWGroup.of_chart_cover
---
## Statement

Suppose a [$T_0$](../properties/t0.md) space $X$ has a point-countable
open cover $(U_i)$, counting the indices, and an open cover $(W_i)$ with
$\overline{W_i}\subseteq U_i$. If each $U_i$ is
[perfectly normal](../properties/perfectly-normal.md) and has a
[point-countable basis](../properties/point-countable-base.md), then $X$
[embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

Choose a point-countable basis $\mathcal B_i$ for each $U_i$.
For $B\in\mathcal B_i$, perfect normality makes $W_i\cap B$ the
[cozero set](../glossary/zero-and-cozero-sets.md) of a continuous real function on $U_i$. Extend that
function by zero. It is continuous at every point outside $U_i$,
since it is zero on the open set $X\setminus\overline{W_i}$.

The cozero sets $W_i\cap B$ form a basis since the $W_i$ cover $X$.
At a point there are only countably many possible indices $i$,
and for each $i$ only countably many choices of $B$ containing it.
Apply the [cozero basis criterion](point-countable-cozero-base-w-group.md). $\blacksquare$
