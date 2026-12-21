---
value: true
status: lean
lean: TopologyByExample.AntipodalIncidence.orbits
---
For a homeomorphism $h$ of $X$ and a set $S\subseteq X$, act by
$$
x\mapsto h(x),\qquad
(g,V)\mapsto(h\circ g,V\mathbin{\triangle}S),\qquad
q\mapsto q\mathbin{\triangle}S,
$$
where $\triangle$ denotes symmetric difference. Membership in the
two sets is toggled together, preserving incidence. Transform each
edge by the same rule on its endpoints and leave its real parameter
unchanged. The map and its inverse preserve basic open sets.

These maps are transitive on $X$ by
[homogeneity](../antipodal-sequences/homogeneous.md), and on each
set of markers by the choices of $h$ and $S$. Any two edges can
be interchanged by a homeomorphism because each is open and
[closed](t1.md). Thus there are at most four orbits. $\blacksquare$
