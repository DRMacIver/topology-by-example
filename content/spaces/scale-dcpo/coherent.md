---
value: false
status: lean
lean: TopologyByExample.ScaleDcpo.not_coherentSpace
---
There are points $x,y$ with no common upper bound. Otherwise the
whole space would be directed and so have a [supremum](d-space.md),
contrary to the [absence of a greatest point](sober.md).

Write $p(k)=\min\{x(k),y(k)\}$. Choose $l$ such that $p(k)>0$ for
$k\ge l$. For each $n$ choose $z_n$ agreeing with $p$ below $n+l$
and taking value zero at $n+l$. The sequence converges both to $x$
and to $y$ by the description of the base.

Adjoin $x$ to the range of this sequence and take the saturation.
This gives a compact saturated set, since a convergent sequence
together with its limit is compact and open covers also cover the
saturation. Do the same with $y$. Since $x,y$ have no common upper
bound, the intersection is exactly the saturation of the range.
It is covered by the open sets $w(k)<p(k)$, since $z_n$ satisfies
this inequality at $k=n+l$. No finite selection covers the intersection,
since $z_n$ eventually agrees with $p$ at each fixed coordinate.
$\blacksquare$
