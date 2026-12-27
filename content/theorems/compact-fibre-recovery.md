---
name: 'Continuous recovery from an intermediate compact set'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.exists_continuous_compactsBetween
---
## Statement

Let $A_x,B_x$ be subsets of a space $Y$ indexed by a space $X$.
For each closed $S\subseteq X$ suppose the family
$$
 \mathcal C(S)=\{K\in\mathcal K(Y):\exists x\in S,\ A_x\subseteq K\subseteq B_x\}
$$
is closed in the Vietoris hyperspace of nonempty compact sets.
Let $\phi:X\to Z$ be continuous with
$A_x\subseteq B_y\Rightarrow\phi(x)=\phi(y)$.
There is a continuous $F:\mathcal C(X)\to Z$ satisfying
$F(K)=\phi(x)$ whenever $A_x\subseteq K\subseteq B_x$.

## Proof

For each $K$ choose any witness $x$ and put $F(K)=\phi(x)$.
If $y$ also works then $A_x\subseteq K\subseteq B_y$, so the value
is well defined. For each closed $D\subseteq Z$, the inverse image
$F^{-1}(D)$ equals $\mathcal C(\phi^{-1}(D))$ and hence is closed.

The [closed family criterion](compact-fibre-inclusions.md) gives
sufficient conditions on the fibres. Applications include recovery
of a [Julia parameter](../families/quadratic-julia-sets/results/recovery.md)
and of a [squared mark](../families/marked-mandelbrot-sets/results/recovery.md). $\blacksquare$
