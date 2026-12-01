---
name: Points with both projections in an open interval form a connected set
status: lean
lean: TopologyByExample.IrrationalSlope.isPreconnected_overInterval
order: 3
---
## Statement

For $a,b\in\mathbb R$, the set $S$ of points $p$ for which
$a<\pi_0(p)\leq\pi_1(p)<b$ is connected.

## Proof

The set $S$ is open. At any of its points take the radius of a basic neighbourhood
small enough that both intervals on the axis lie inside $(a,b)$. The other
points of this neighbourhood lie on the axis, where their two projections coincide.

Let $U,V$ be nonempty open sets in $S$. As $S$ is open, they are open in the
whole space. Take $p\in U$ and $p'\in V$. Choose $\eta>0$ small enough that the
basic neighbourhoods $N_\eta(p)$ and $N_\eta(p')$ lie in $U$ and $V$, respectively,
and that the $\eta$-intervals around $\pi_0(p)$ and $\pi_0(p')$ lie in $(a,b)$.

The [projection approximation argument](closures-meet.md) gives a point $q$
whose two projections are within $\eta$ of $\pi_0(p)$ and $\pi_0(p')$, one near
each. Thus $q$ belongs to $S$. The [closure criterion](closure-of-neighbourhoods.md)
puts $q$ in the closures of both basic neighbourhoods. Hence the closures of $U$
and $V$ in $S$ meet. A separation of $S$ would give two disjoint nonempty sets
which are both open and closed in $S$, contrary to this intersection property.
$\blacksquare$
