---
value: false
status: lean
lean: TopologyByExample.ThomasPlank.not_pseudocompactSpace
---
Choose distinct real numbers $x_0, x_1, x_2, \dots$, let $d_m = (x_m, m)$ and
$E = \{d_m : m \in \mathbb{N}\}$. Let $f(d_m) = m$ for every $m$, and $f(z) = 0$ for every other
point $z$ of $D$. Then $f$ is unbounded; we show that it is continuous.

*Each $d_m$ is isolated*, since $x_m$ and $m$ are isolated in their factors.

*$E$ is closed.* Let $z \in D \setminus E$. If $z = (s, n)$ with $n$ a natural number, the row of
$n$ is an open set containing $z$ and meeting $E$ only in $d_n$, which is not $z$; removing the
closed point $d_n$ leaves a neighbourhood of $z$ disjoint from $E$. If $z = (x, \omega)$ with $x$
real, the column of $x$ is an open set containing $z$ and meeting $E$ in at most one point, since
the $x_m$ are distinct; removing it leaves a neighbourhood of $z$ disjoint from $E$.

So $f$ is continuous at each $d_m$, which is isolated, and at each point of the open set
$D \setminus E$, on which $f$ is zero. Hence $f$ is an unbounded continuous real function on $D$,
and $D$ is not pseudocompact. $\blacksquare$
