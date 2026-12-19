---
name: Linear order from strongly locally homogeneous cuts
kind: implication
hypotheses: [t1, strongly-locally-homogeneous, cut-point-space]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.HomeoGroups.linearlyOrderable_of_slh_cutPoint
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_1$](../properties/t1.md) [cut-point space](../properties/cut-point-space.md)
is [linearly orderable](../properties/linearly-orderable.md).

## Proof

Let $X$ be such a space. No puncture $X\setminus\{p\}$ admits a partition
into three nonempty open sets. Indeed, a triple of points, one in each part,
[determines the puncture](countable-three-part-punctures.md) by the following
argument. If another puncture $q$ gave the same triple, at least one pair
of corresponding parts $U,V$ would satisfy $q\notin U$ and $p\notin V$.
Then
$$
U\cap V=(U\cup\{p\})\cap(V\cup\{q\})
$$
would be nonempty, closed and open, and would miss $p$. But a small
homeomorphism supported away from the triple can move $p$, since
connectedness precludes isolated points. This is a contradiction.

Each puncture therefore has exactly two open connected components, its
*sides*. Each side has the missing point in its closure, since otherwise
that side would be clopen.

For distinct $p,q$, choose $a$ on the side opposite $q$ at $p$.
A homeomorphism fixing $q$ and $a$ can move $p$ to a point $y$ in
the side of $q$, by strong local homogeneity. Hence $y$ separates $a$
from $q$. The side containing $a$, together with $p$, is connected
and misses $y$. Thus $y$ separates $p$ from $q$.

Now use the [construction of the order from two sides](homogeneous-spaces-cut-point-order.md).
The arguments there for separating triples and orienting the cuts require
only connectedness, two open connected sides at every point and a separator
for each distinct pair. They give a linear order whose open rays are
precisely the sides.

The order topology is therefore coarser than or equal to the given one.
Between any two points lie two further points, since every pair has a
separator. Rays at these intermediate points give the original pair
neighbourhoods with disjoint closures. Hence $X$ is
[Urysohn](../properties/urysohn.md), so
[regular](slh-urysohn-implies-regular.md) and therefore
[locally connected](regular-strongly-locally-homogeneous-open-components-implies-locally-connected.md).
A connected open neighbourhood of $x$ meets both sides at $x$ and contains
the interval between any two of its points. Thus it contains an open order
interval about $x$. The two topologies coincide. $\blacksquare$
