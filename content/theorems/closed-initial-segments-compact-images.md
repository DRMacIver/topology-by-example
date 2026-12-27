---
name: Simultaneous limits in uncountable compact images
kind: general
concerns: {properties: [compact, countable-k-network, t1, countable]}
status: lean
lean: TopologyByExample.HasClosedInitialSegments.compact_image
---
## Statement

Let $X$ be [T₁](../properties/t1.md) and $r:X\to L$ an injection into
a linearly ordered set. Suppose $F\cap\{x:r(x)<a\}$ is closed for
every proper closed $F\subset X$ and every $a\in L$.

Let $Y$ be [compact](../properties/compact.md) with a
[countable k-network](../properties/countable-k-network.md), and let
$p:Y\to X$ be continuous. If $p(Y)$ is uncountable, it is dense,
contains a sequence converging to every point of $X$, and has no
countable k-network.

## Proof

The fibres $K_x=p^{-1}(\{x\})$ are closed in $Y$, hence compact.
Order $X$ by $r$. Since $p(Y)$ is uncountable, the
[approximation of fibres](countable-k-network-earlier-fibres.md)
gives some $x\in p(Y)$ and a sequence $x_n\in p(Y)$ with
$r(x_n)<r(x)$ such that each open set containing $K_x$ eventually
contains the whole fibre $K_{x_n}$.

For any nonempty open $U\subseteq X$, the set
$$
p^{-1}\bigl((X\setminus U)\cap\{z:r(z)<r(x)\}\bigr)
$$
is closed in $Y$ and misses $K_x$. Its complement therefore contains
$K_{x_n}$ eventually. The fibres $K_{x_n}$ are nonempty, so
$x_n\in U$ eventually. This proves convergence to every point of $X$
and hence density of $p(Y)$.

The compact subspace $p(Y)$ would be
[countable if it had a countable k-network](compact-initial-segments-countable-k-network.md).
$\blacksquare$
