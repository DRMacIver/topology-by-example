---
value: true
status: lean
lean: TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
---
Let $q$ be the [antipodal quotient map](results/sphere-quotient.md) from the
sphere. This map is open: for an open set $V$ on the sphere, the inverse
image of $q(V)$ is $V\cup(-V)$, which is open.

Given a neighbourhood $U$ open about $q(x)$, choose disjoint open sets
$A,B$ about $x,-x$ respectively. By
[local arc connectedness of the sphere](../sphere/locally-arc-connected.md),
there is an arc connected open neighbourhood $V$ of $x$ inside
$A\cap(-B)\cap q^{-1}(U)$. It contains no antipodal pair since $V\subseteq A$
and $-V\subseteq B$. Hence $q$ is injective on $V$. The images of its arcs
join any two distinct points of $q(V)$, an open neighbourhood of $q(x)$
inside $U$. $\blacksquare$
