---
value: true
status: lean
lean: TopologyByExample.CircleTower.compactOpen
---
Write $D_i(V)$ for the [saturation](second-countable.md) of a set
on circle $i$. Evaluation is continuous by [local compactness](locally-compact.md).
Fix $i$. For every antipodal pair on circle $i$ require that the
images under $h$ lie in the saturations of two disjoint open sets
on that circle. This is an open condition on $(h,z)$ for the pair
$z,-z$, and holds for all $z$ at the identity. Compactness of the
circle gives a neighbourhood of the identity where it holds
simultaneously for every pair.

No point above level $i$ can then map to level $i$ or below.
Indeed, such a point is a common specialisation of some antipodal
pair on circle $i$. If its image were at level $i$ or below, the
images of the pair would have a common specialisation on circle
$i$. The unique such descendant of each image would have to
belong to both disjoint open sets.

Let $U$ be open about a point on circle $i$, and choose an open
arc $V$ about it with closure in $U_i$. Require in addition that
$h$ send the compact complement of $U_i$ on the circle into
$D_i(\mathbb S^1\setminus\overline V)$. If $h(t)\in D_i(V)$,
then $t$ has level at most $i$. Its descendant on circle $i$
must be in $U_i$, since otherwise $h(t)$ would also belong to
the disjoint saturation. Thus $t\in U$. This proves continuity
of inverse evaluation at the identity, and composing with fixed
homeomorphisms gives it everywhere. Passing to the compact-open
topology gives continuity of inversion and, by evaluating twice,
of composition. $\blacksquare$
