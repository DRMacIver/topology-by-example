---
name: Cozero complements from a dense product with an ordered factor
kind: general
concerns: {properties: [linearly-orderable, metrizable, separable, normal, t1, cozero-complemented]}
status: lean
lean: TopologyByExample.ChartGood.cozero_of_dense_product
---
## Statement

Let $L$ be a nonempty linear order without a greatest element, with
the [order topology](../properties/linearly-orderable.md). Assume
that each nonempty set bounded above has a supremum and every
countable set is bounded above. Let $Y$ be a
[separable](../properties/separable.md) subspace of a
[metrizable](../properties/metrizable.md) space $T$.

Suppose a [normal](../properties/normal.md) [$T_1$](../properties/t1.md)
space $X$ contains $L\times Y$ as a dense subspace. Suppose the two
coordinates extend continuously to $p:X\to L$ and $q:X\to T$ and
that each $\{x:p(x)\le b\}$ is contained in the closure of some
countable subset of $X$. Then $X$ is
[cozero complemented](../properties/cozero-complemented.md).

## Proof

Let $U$ be the nonzero set of a continuous real function. By
[uniform stabilization](long-order-uniform-stabilization.md), for
some $a\in L$ and $A\subseteq Y$ the trace of $U$ on
$[a,\infty)\times Y$ equals $[a,\infty)\times A$.

Choose an open set $W\subseteq T$ with
$W\cap Y=Y\setminus\overline A$. Fix $b>a$ and use normality to
choose a continuous real function $g$ equal to zero on $\{p\le a\}$
and one on $\{p\ge b\}$. Then $V=\{g\ne0\}\cap q^{-1}(W)$ is a
cozero set because $W$ is open in a metrizable space. The open sets
$U,V$ have disjoint traces on the dense product, so they are disjoint.

Every $(s,y)$ with $s\ge b$ lies in $\overline U\cup V$, according
as $y\in\overline A$ or $y\notin\overline A$. Take a countable
$D$ with $\{p\le b\}\subseteq\overline D$. For each point of
$D\setminus\overline U$ choose a cozero neighbourhood disjoint from
$\overline U$ by normality. Their union with $V$ is still cozero,
remains disjoint from $U$, and together with $U$ is dense in $X$. $\blacksquare$
