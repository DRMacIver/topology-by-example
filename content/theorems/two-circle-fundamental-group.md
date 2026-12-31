---
name: 'Free groups on the centres of the two-circle construction'
kind: general
concerns:
  properties: [locally-one-euclidean, aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, trivial-first-homology, finitely-generated-homology]
status: lean
lean: TopologyByExample.HalfLineBridges.calculate
---
## Statement

In the [two-circle construction](two-circle-real-charts.md) let the
space $X$ of centres be infinite and [$T_1$](../properties/t1.md).
In each circle fix an open subspace homeomorphic to $\mathbb R$, and
place the intervals of the construction there by translates through
distinct multiples of $8$.

At every basepoint of the resulting space $Y$ the
[fundamental group](../glossary/fundamental-group.md) is free of rank
$|X|$. First integral [homology](../glossary/singular-homology.md) is
free abelian of rank $|X|$. The space $Y$ is
[aspherical](../properties/aspherical.md), and its singular homology
groups in degrees at least two vanish with coefficients in any
commutative ring.

## Proof

We order the real charts so that each chart after the first meets
the earlier union in two disjoint open intervals, both meeting the
first chart.

*The first circle.* Start with the chosen copy $A_0$ of $\mathbb R$ in $A$. It omits
one point of the circle. Add the chart consisting of $A$ minus the
point of coordinate $0$ in $A_0$. Its overlap with $A_0$ is the
union of two open rays.

*The second circle.* In the real chart on $B$, the points shared with
$A$ form the two open halves of each junction interval. These are unit
intervals with integer endpoints. All of them lie in $A_0$. There are
infinitely many since the isolated centres are dense in $X$, by induction
on the bases of disjoint tails, and any finite set would be closed in $X$.
Their positions are bounded below and locally finite in the real chart.
List their midpoints in increasing order as
$t_0<t_1<\cdots$. This sequence tends to $+\infty$ and consecutive
midpoints are at least one unit apart.

Add each open interval $(t_n,t_{n+1})$ in order. These intervals are
disjoint, so the overlap at this step consists exactly of
$$
(t_n,t_n+1/2)\quad\text{and}\quad(t_{n+1}-1/2,t_{n+1}).
$$
The points of $B$ now covered are precisely the ray
$(t_0-1/2,\infty)$ in its real chart. Add the open arc of $B$ complementary
to $[t_0,t_1]$. It contains the point omitted by the real chart.
Its overlap with the earlier union is
$(t_0-1/2,t_0)\cup(t_1,\infty)$. Both parts meet $A_0$, the second
at $t_2$. We have covered the entire complement of the centres.

*One chart per centre.* Well-order $X$ with all dependencies earlier,
by first ordering the ranks of the given well-founded relation and
then well-ordering each rank. For each $x$ add the interior of the
curve for $K(x,0)$, meaning the image of its open parameter interval.
All its other centres are earlier, by induction on the disjoint-tail
decomposition. The new centre has appeared in no earlier chart for the
same reason. Thus the overlap consists of the two open intervals on
the two sides of $x$. Each meets $A_0$ near the corresponding outer
mark of the curve.

*The groups.* All the charts and all the individual sides are
contractible. There are countably many additional charts for the circles
and one per centre, so $|X|$ charts after the initial one. The
[free group theorem for this cover](free-groups-two-sided-overlaps.md)
and the [first homology formula](first-homology-two-sided-overlaps.md)
give the two groups of rank $|X|$. The same cover gives
[vanishing in higher homology](homology-two-sided-overlaps.md).
Since real charts give local path connectedness, it also gives
[asphericity](aspherical-two-sided-overlaps.md). $\blacksquare$
