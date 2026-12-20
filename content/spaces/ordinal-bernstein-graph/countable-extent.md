---
value: true
status: lean
lean: TopologyByExample.OrdinalBernsteinGraph.countable_extent
---
Suppose an uncountable set $D\subseteq X$ has no accumulation point.
Fix a countable base $\mathcal B$ for the line. For each $x\in X$
choose an open rectangle $U_x\times V_x$ about $x$, with
$U_x\in\mathcal B$, which meets $D$ only possibly at $x$.

*Bounded levels.* The map $x\mapsto(U_x,a(x))$ is injective on $D$.
Two points of $D$ giving the same pair would lie in each other's
rectangles. Thus only countably many points of $D$ have ordinal
coordinate below any fixed countable bound.

*An uncountable closed set.* For $U\in\mathcal B$ let
$D_U=\{x\in D:r(x)\in U\}$. Put
$$
K=\mathbb R\setminus\bigcup\{U\in\mathcal B:D_U\text{ is countable}\}.
$$
This set is closed and uncountable. Indeed, only countably many points
of $D$ have real coordinate outside $K$, and $r$ is injective.

*One level for all the large sets.* Construct a strictly increasing
sequence $(\alpha_n)$ of countable ordinals, starting at $0$, such
that whenever $D_U$ is uncountable, some point of $D_U$ has ordinal
coordinate in $(\alpha_n,\alpha_{n+1})$. Given $\alpha_n$, choose one
point above it for each such $U$, using the bounded-level observation.
Take $\alpha_{n+1}$ greater than $\alpha_n$ and all the chosen
coordinates. This is possible since
[countable subsets of $\omega_1$ are bounded](../omega-one/results/countable-sets-bounded.md).

Let $\delta=\sup_n\alpha_n$ and take the point $x$ chosen for
$(K,\delta)$. Since $r(x)\in K$, the set $D_{U_x}$ is uncountable.
The neighbourhood $V_x$ of $\delta$ contains $(\alpha_n,\delta]$
for some $n$. Our construction gives a point of $D_{U_x}$ with
ordinal coordinate strictly between $\alpha_n$ and $\alpha_{n+1}$.
This point belongs to $U_x\times V_x$ and differs from $x$, a
contradiction. $\blacksquare$
