---
value: true
status: lean
lean: TopologyByExample.Spaces.AffineOrder.compactOpenHomeoGroup
---
Write $(a,r)$ for the map $t\mapsto a+rt$. If $(a,r)\le(b,s)$, then
$$
r\le s,\qquad 0\le b-a\le 6(s-r).
$$
Indeed, each step increases the slope by its old value and the
constant term by at most six times that value.

Put $d=(f_6 f_0^{-1})^2=(12,1)$. Suppose a
[left translation](uniquely-homogeneous.md) $h$ by $(b,s)$ satisfies
$1\le h(1)$ and $d\le h(d)$. The first test gives $s\ge1$ and $b\ge0$.
The second gives $b+12s-12\le 6(s-1)$, forcing $s=1$ and $b=0$.

For any homeomorphism $g$, the two tests $g(1)\le h(1)$ and
$g(d)\le h(d)$ therefore force $g^{-1}h$ to be the identity.
Each asks that a singleton be sent into an open upper set. Hence every
singleton in the compact-open homeomorphism group is open, so composition
and inversion are continuous. $\blacksquare$
