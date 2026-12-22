---
name: The periodic double as an amalgam
status: lean
lean: TopologyByExample.PeriodicDouble.group_amalgam
order: 1
---
## Statement

The projection $T\to P$ is a covering map, $f$ is injective on fundamental groups, and
the fundamental group of $D$ at a point of $T$ is the amalgamated product of two
copies of $\pi_1(Q\times K)$ along $\pi_1(T)$, with both maps induced by $f$.

## Proof

*The projection is a covering map.* Fix $x\in P$. The points of $T$ lying over
points $y\ge x$ split into the disjoint sets
$$
\{(y,m+e(x,y)):y\ge x\},\qquad m\in\mathbb Z.
$$
Additivity of $e$ shows that each of these sets is open and that the projection carries it isomorphically onto the set of
points above $x$. Hence the projection is a covering map.

*The map $f$ is injective on fundamental groups.* The composite of $f$ with
the projection to $Q$ is the covering $T\to P$ followed by
the inclusion of $P$ in $Q$. The covering is injective on
fundamental groups. The inclusion is too, since Higman's group is
[built from the groups of the four blocks](../../higman-four-block-complex/abelian-fundamental-group.md)
by amalgamated products along injective maps.

*The amalgam.* The open sets $A_i=X_i\cup T$ cover $D$ and meet in $T$. Each retracts
onto $X_i$ by sending $t$ to the copy of $f(t)$. This retraction is
a homotopy equivalence. Keep each point fixed until the last instant
of the homotopy and then apply the retraction. Continuity at the
last instant follows because every open set containing the image
also contains the original point.

All three sets are [path connected](../path-connected.md). Composing the inclusions of $T$ with the retractions
gives $f$ on both sides. The van Kampen theorem gives the stated amalgam. $\blacksquare$
