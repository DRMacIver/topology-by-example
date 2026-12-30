---
name: 'Every homeomorphism of the two-circle space fixes the pole of the first circle'
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property, locally-countable, t1]
status: lean
lean: TopologyByExample.HalfLineBridges.Invariance.fixed
---
## Statement

Let the space $X$ of centres in the
[two-circle construction](two-circle-real-charts.md) be an uncountable
[$T_1$](../properties/t1.md) space in which each point has a
neighbourhood with countable closure. Place the intervals of each circle
inside a punctured circle parametrised by $\mathbb R$, translating their
coordinates by distinct nonnegative multiples of $8$. Let $p$ be the
omitted point of the first circle $A$, called its *pole*. Then every
homeomorphism of the resulting space $Y$ fixes $p$.

## Proof

Write $B$ for the second circle, $L_i,R_i$ for the two intervals on $A$
belonging to an isolated centre $i$, and $J_{ij}$ for the interval on $B$
belonging to a pair, with midpoint $q_{ij}$. As in the
[construction](two-circle-real-charts.md), the points assigned to $i$ are
those of $L_i$ and $R_i$ and all the $q_{ij}$. No points are assigned to a
nonisolated centre. For $y\in Y$ let
$$
K(y)=\bigcap_{U\in\mathcal N(y)}\operatorname{int}\overline U.
$$
Every homeomorphism carries $K(y)$ onto the corresponding set at
the image of $y$. We prove that $K(p)$ alone is uncountable.

By the [triple contact argument](two-circle-triple-contact.md),
$K(p)$ contains every nonisolated centre. There are uncountably many
of these, since the isolated centres form a countable set.

For any $y$, there are at most countably many noncentres in $K(y)$.
Indeed, [all but countably many noncentres](two-circle-regular-points.md)
have a basis of closed neighbourhoods. Any such point other than $y$
has a closed neighbourhood missing $y$ by the $T_1$ property.
Its complement witnesses that the point lies outside $K(y)$.

It remains to count the centres in $K(y)$ for $y\ne p$.

* For $y\in X$ choose a neighbourhood $U$ in $X$ with countable
  closure. The region consisting of those centres in $U$ and the
  points assigned to them is a neighbourhood of $y$ in $Y$. Its
  closure meets $X$ only in $\overline U^{\,X}$ because a centre
  outside that closure has a disjoint neighbourhood of the same form.
* For $y\in A\setminus\{p\}$ take a bounded open interval about its
  coordinate. It meets only finitely many $L_i,R_i$. All other
  centres have a neighbourhood missing this interval, by deleting
  the finitely many corresponding labels from $X$ and using the
  resulting region.
* For $y\in B$, the set $K(y)$ is contained in
  $\operatorname{int}\overline B$. This interior contains no centre.
  Indeed, every neighbourhood of a centre contains an isolated centre
  $i$, by descending the well-founded relation. Every neighbourhood
  of $i$ in turn meets the open subinterval $(0,1)$ of $L_i$, which
  misses $\overline B$.

Thus the pole is characterised by the size of $K(p)$, and every
homeomorphism fixes it. $\blacksquare$
