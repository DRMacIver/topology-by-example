---
value: true
status: lean
lean: TopologyByExample.CofiniteOrigins.localContractible
---
Given an open neighbourhood $U$ of $x$, choose an open interval
$J$ about the [height](index.md) $h(x)$ such that every positive
point of $J$ lies in $U$. Take $V=U\cap h^{-1}(J)$ and choose a
positive $c\in J$.

Define $H(0,y)=y$ on $V$ and for $0<s\le 1$ let $H(s,y)$ be the
positive point of height
$$
(1-s)h(y)+sc.
$$
This height belongs to $J$, so $H$ takes values in $V$. Its height
is continuous, which gives continuity of $H$ at positive times.

For continuity at $(0,y)$, let $W$ be an open neighbourhood of $y$
in $V$. Choose an interval about $h(y)$ whose positive points all
lie in $W$. Restrict the input point to $W$ and the output height
to this interval. These two open conditions give a neighbourhood
of $(0,y)$ mapped into $W$, including at time zero. Thus $H$ contracts
$V$ to $c$. $\blacksquare$
