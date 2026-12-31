---
name: Uniform stabilization of maps into a space with a Gδ diagonal
kind: general
concerns: {properties: [linearly-orderable, separable, t2, gdelta-diagonal]}
status: lean
lean: TopologyByExample.ChartGood.stable_prod
---
## Statement

Let $L$ be a nonempty linear order with the
[order topology](../properties/linearly-orderable.md) in which each
nonempty set bounded above has a supremum and every countable set is
bounded above. Let $T$ be [separable](../properties/separable.md) and
$Y$ [Hausdorff](../properties/t2.md) with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

Every continuous $f:L\times T\to Y$ has a $b\in L$ such that
$f(x,t)=f(y,t)$ for all $x,y\ge b$ and all $t\in T$.

## Proof

Write the diagonal of $Y$ as $\bigcap_n U_n$ with each $U_n$ open.
Let $D$ be a countable dense subset of $T$. For $t\in D$ and
$n\in\mathbb N$, the open set
$\{(x,y):(f(x,t),f(y,t))\in U_n\}$ contains the diagonal of $L$.
It therefore contains a [final square](long-order-final-square.md)
starting at some $b_{t,n}$. Choose a common upper bound $b$ of
these countably many starting points.

For $x,y\ge b$ the two functions $f(x,-)$ and $f(y,-)$ agree on
$D$. Their equalizer is closed since $Y$ is Hausdorff, so they
agree everywhere. $\blacksquare$
