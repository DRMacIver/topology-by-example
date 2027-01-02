---
value: false
status: lean
lean: TopologyByExample.LowerLongRay.not_countableDenseHomogeneousSpace
---
A set that contains, for every $x\in M$, a point $y\le x$ is dense, since every nonempty open set contains
a ray $(\leftarrow,x]$. Let $R=\{r_n:n\in\mathbb N\}$, where $r_n=(0,2^{-(n+1)})$. For every $x\in M$ some
$r_n$ is less than $x$, so $R$ is dense, and $r_0$ is its greatest element.

Choose a strictly increasing sequence $s_0<s_1<\cdots$ in $M$ with $s_0>r_0$. The set
$R\cup\{s_n:n\in\mathbb N\}$ is countable and dense, and it has no greatest element.
[Homeomorphisms preserve the order](index.md), so the image of $R$ under a homeomorphism has a greatest
element and cannot be this set. $\blacksquare$
