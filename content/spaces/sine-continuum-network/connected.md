---
value: true
status: lean
lean: instance
---
Fix $a\in D$ and $r>0$. Let $H$ be the union of all copies $K_n$
that contain $a$ and lie in $B(a,r)$. These copies are
[connected](../arcless-hereditarily-decomposable-continuum/connected.md)
and have a point in common.

For each $b\in D\cap B(a,r)$ and every $\varepsilon>0$ with
$\|b-a\|+\varepsilon<r$, the defining approximation property gives
a copy in $H$ meeting $B(b,\varepsilon)$. Hence $H$ is dense in
$B(a,r)$. For any $X\subseteq Y\subseteq E$,
$$
H\subseteq Y\cap B(a,r)\subseteq\overline H,
$$
so the trace $Y\cap B(a,r)$ is connected.

Any two points of $Y$ lie in such a trace for sufficiently large $r$.
Therefore $Y$ is connected, in particular for $Y=X$. $\blacksquare$
