---
name: A criterion for total disconnectedness using light maps
kind: general
concerns:
  properties: [lindelof, punctiform, regular, sigma-compact, t1, totally-disconnected]
status: lean
lean: TopologyByExample.isTotallyDisconnected_of_light_of_isLindelof_sdiff
---
## Statement

Let $f:X\to Y$ be a continuous map with
[totally disconnected](../properties/totally-disconnected.md) fibres, where
$Y$ is [regular](../properties/regular.md), [$T_1$](../properties/t1.md)
and [punctiform](../properties/punctiform.md). Let $E\subseteq X$ and suppose
$f(E)$ lies in a [$\sigma$-compact](../properties/sigma-compact.md)
subspace $H$ of $Y$.

Suppose open subsets $U_i$ of $X$ cover $X\setminus E$ and that for each $i$
there is a $\sigma$-compact $K_i\subseteq Y$ with $f(U_i)\subseteq H\cup K_i$.
Then every $A\subseteq X$ for which $A\setminus E$ is
[Lindelöf](../properties/lindelof.md) is totally disconnected.

## Proof

Choose a countable set $J$ of indices for which the $U_i$, $i\in J$, cover
$A\setminus E$. Then $f(A)$ lies in the $\sigma$-compact subspace
$$
S=H\cup\bigcup_{i\in J}K_i.
$$
Regularity, $T_1$ and punctiformity pass to $S$, so it is
[zero-dimensional](sigma-compact-regular-t1-punctiform-implies-zero-dimensional.md).
Any two distinct points of $S$ are therefore
[separated by a clopen set](zero-dimensional-t0-implies-totally-separated.md).
Every nonempty connected subset of $A$ has singleton image in $S$ and thus
lies in a totally disconnected fibre. It follows that it has just one point.
$\blacksquare$
