---
value: false
status: lean
lean: TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
---
Suppose there is a multiplication with pointed unit homotopies.
Let $p:S^2\to\mathbb{R}P^2$ be the [antipodal quotient](results/sphere-quotient.md)
and choose $e$ above the unit.

*Lifting the multiplication.* The map $p$ is a covering, since every open
hemisphere is disjoint from its antipodal image. Since $S^2\times S^2$
is simply connected, the multiplication composed with $p\times p$ lifts to a
map $m:S^2\times S^2\to S^2$ taking $(e,e)$ to $e$. The unit homotopies
lift to homotopies from $m(e,-)$ and $m(-,e)$ to the identity. Indeed, the
endpoint lifts agree with the identity at $e$, so they agree everywhere.
These homotopies fix both points over the unit, by uniqueness of path
lifting. In particular $m(-e,e)=-e$. The maps $m(-e,-)$ and $-m(e,-)$
are lifts of the same map and agree at $e$, so they coincide. Moving $e$
to $-e$ along a path in the first argument gives a homotopy from $m(e,-)$
to $m(-e,-)=-m(e,-)$. Since $m(e,-)$ is homotopic to the identity, the
identity is homotopic to the antipodal map.

*Transport along the homotopy.* Regard $S^2$ as the unit imaginary
quaternions. For nearby points $u,v$ the quaternion $a=1-vu$ is nonzero
and satisfies $au=va$, since $u^2=v^2=-1$. By uniform continuity,
subdivide the time interval so that this construction applies at successive
times for every starting point $x$. Multiplying the resulting factors,
with the latest on the left, gives a continuous nonzero quaternion
$q(x)$ satisfying $q(x)x=-xq(x)$.

The real parts of the two sides show that the imaginary part of $q(x)$
is perpendicular to $x$. This imaginary part cannot vanish, since a
nonzero real quaternion commutes with $x$ and cannot anticommute with it.
This gives a nowhere vanishing tangent field on the two-sphere,
contradicting the hairy ball theorem. $\blacksquare$
