---
name: 'A countable dispersion set for the two-circle construction'
kind: general
concerns:
  properties: [has-countable-dispersion-set, t1]
status: lean
lean: TopologyByExample.HalfLineBridges.Bands.dispersion
---
## Statement

Let the space of centres in the [two-circle construction](two-circle-real-charts.md)
be [$T_1$](../properties/t1.md), and place the intervals on the circles as for the
[theorem on closed neighbourhoods](two-circle-regular-points.md). The resulting
space has [a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Take a countable dense set $E$ in the union of the two circles.
It is dense in the full space. Delete $E$ together with the countably
many points outside the set $X$ of centres that
[have no basis of closed neighbourhoods](two-circle-regular-points.md).

Any remaining point $y\notin X$ can now be separated from any other
remaining point $z$ by a relatively clopen neighbourhood. Indeed,
choose a closed neighbourhood $K$ of $y$ inside one open circle
missing $z$. Take a small open interval about $y$ inside $K$
with its endpoints in $E$. Its closure stays inside $K$ and in
the circle adds at most those two endpoints. Thus after the
deletions the interval is clopen.

Consequently every remaining connected subset with two or more points
lies in $X$. But $X$ is [scattered](../properties/scattered.md).
Given a nonempty $S\subseteq X$, choose $x$ minimal for $\prec$ such that
some $K(x,n)$ meets $S$. If $K(x,n)$ contained a point of $S$ other
than $x$, that point would lie in some $P_j=K(x_j,m_j)$ with
$x_j\prec x$, contrary to minimality. Hence $K(x,n)\cap S=\{x\}$, and
$x$ is isolated in $S$. As $X$ is $T_1$, the set $\{x\}$ is clopen in
$S$, so $S$ is disconnected if it has more than one point.
$\blacksquare$
