---
value: true
status: lean
lean: instance
---
Let $U$ be an open square with sides parallel to the coordinate axes.
The [trace $G\cap U$ is path connected](../rational-grid/locally-path-connected.md).
Fix $z\in (X\setminus G)\cap U$ and choose nested open squares $U_n$ with
the same orientation, centred at $z$, contained in $U$, and with side
lengths tending to zero.

In each $U_n$ choose a rational pair $p_n$. Join $p_n$ to $p_{n+1}$ inside
$G\cap U_n$ by two perpendicular segments. Traversing these paths on the
successive intervals $[n,n+1]$ gives a continuous map
$\gamma:[0,\infty)\to G\cap U$. Since $\gamma([n,\infty))\subseteq U_n$,
the map tends to $z$ at infinity. Thus the map $t\mapsto\gamma(1/t)$
on $(0,1]$ extends continuously to $0$ with value $z$, giving a path from
$z$ into $G\cap U$ inside $X\cap U$.

It follows that $X\cap U$ is path connected. These traces form an open
base for $X$. $\blacksquare$
