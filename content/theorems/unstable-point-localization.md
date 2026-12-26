---
name: Small deformations missing a point can be localized
kind: general
concerns:
  properties: [metrizable, compact]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.localize
---
## Statement

Let $a$ be a point of a metric space $X$. Say that $a$ is
**homotopically unstable** if for every $\varepsilon>0$ there is a
homotopy $H$ starting at the identity with
$$
d(x,H(x,t))<\varepsilon\quad\text{and}\quad H(x,1)\ne a
$$
for all $x\in X$ and $0\le t\le1$.
Given any open neighbourhood $U$ of such a point, one can also require
the homotopy to fix $X\setminus U$ throughout.

## Proof

Choose $r>0$ so that the closed ball of radius $r$ about $a$ lies in
$U$. Choose a homotopy as in the definition with displacement less
than $\min(r,\varepsilon)$. Let $u:X\to[0,1]$ be continuous, equal to
one on the closed ball and zero off $U$. Replace $H(x,t)$ by
$H(x,u(x)t)$. On the ball the last map misses $a$ by choice of $H$.
Off the ball the displacement bound keeps the image away from $a$ at
all times. $\blacksquare$
