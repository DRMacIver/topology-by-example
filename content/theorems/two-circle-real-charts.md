---
name: 'A closed copy with real charts and two open circles'
kind: general
concerns:
  properties: [locally-one-euclidean, connected, has-cut-point, t2, compact, countably-compact, lindelof, countable-spread, hereditarily-separable]
status: lean
lean: TopologyByExample.HalfLineBridges.representation
---
## Statement

Let $X$ be a topological space with a well-founded relation $\prec$ and,
at each $x\in X$, a neighbourhood base $(K(x,n))_{n\in\mathbb N}$ of the
following form. There is a countable
set $D$ of points $i$ with $K(i,n)=\{i\}$ for every $n$. At each
$x\notin D$ there are pairwise disjoint sets
$P_j=K(x_j,m_j)$ missing $x$, with $x_j\prec x$, such that
$$
K(x,n)=\{x\}\cup\bigcup_{j\ge n}P_j.
$$

There is a closed embedding of $X$ into a
[locally 1-Euclidean](../properties/locally-one-euclidean.md) space $Y$
in which the complement of $X$ is dense and compact, and is the union of
two open subspaces of $Y$ homeomorphic to the
[circle](../spaces/circle/index.md).

The space $Y$ is [compact](../properties/compact.md),
[countably compact](../properties/countably-compact.md) or
[Lindelöf](../properties/lindelof.md), has
[countable spread](../properties/countable-spread.md), or is
[hereditarily separable](../properties/hereditarily-separable.md),
if and only if $X$ has the same property. If $X$ is nonempty then $Y$ is
[connected](../properties/connected.md), has no
[cut point](../properties/has-cut-point.md) and is not
[Hausdorff](../properties/t2.md).

The construction of $Y$ in the proof is called the *two-circle
construction*, and the points of $X$ are its *centres*.

## Proof

We construct a simple parametrised curve through each basic set, trace
out real charts along these curves and recover the original topology on
the points of $X$. A *real chart* is a homeomorphism from an open interval
onto an open subspace. Call the points of $X$ the *centres*.

*Two circles and their common intervals.* Start with circles $A$ and
$B$. On $A$ take two disjoint open intervals $L_i,R_i$ for each $i\in D$,
all these intervals pairwise disjoint. Give each coordinates $(0,4)$
and mark the point at $1$. On $B$ take pairwise disjoint open intervals
$J_{ij}$ for all ordered pairs $i,j\in D$, with coordinates $(-1,1)$.
Such choices are possible since both families are countable. For example,
inside a copy of $\mathbb R$ in each circle, translate the intervals by
distinct multiples of $8$.

Choose an injection $d:D\to\mathbb N$ and write
$$
c_i=2+\frac{1}{d(i)+1},\qquad a_i=2+\frac{1}{d(i)+2}.
$$
The intervals $(a_i,c_i)$ are disjoint. Identify $(-1,0)$ in $J_{ij}$
increasingly and affinely with $(a_j,c_j)$ in $R_i$. Identify $(0,1)$
in $J_{ij}$ decreasingly and affinely with $(a_i,c_i)$ in $L_j$.
The point $q_{ij}$ at $0$ in $J_{ij}$ remains a point of $B$ alone.
Each identification is between open intervals and no point is used
twice. Thus both circles embed as open subspaces in their union with
these identifications. The neighbourhoods from the two circles agree
on their overlap.

*Passing between marks.* From the mark in $R_i$ go outwards towards
$c_j$, take $q_{ij}$ as the next point, then go from just below $c_i$
in $L_j$ inwards to its mark. This is a simple curve. Near $q_{ij}$ its
two sides are the two halves of an interval in $J_{ij}$. Elsewhere
between the marks it follows $A$. In particular it omits the two points
at the cuts in $A$. Call this curve the *connector* from $i$ to $j$.
It meets no centre.

Adjoin all centres as distinct new points. To keep track of disjointness,
assign $L_i$, $R_i$ and all $q_{ij}$ for fixed $i$ to $i$. The sets of
points assigned to different centres are disjoint. A connector uses only
points assigned to its two centres.

*Curves for the basic sets.* By recursion on $\prec$, for each $K(x,n)$
construct an injective curve parametrised by $[0,1]$ through exactly
the centres of $K(x,n)$, passing through $x$ at $1/2$. It uses only
points assigned to these centres in addition to the centres themselves.
Its initial point is a left mark and its final point is a right mark.
It approaches each mark along the side of coordinate less than $1$,
leaving the part beyond the mark free for a connector. At the right
mark this free part includes all junctions assigned to its centre.

For $i\in D$, go down $L_i$ from its mark towards $0$, pass through $i$,
and go up $R_i$ from just above $0$ to its mark. Use this same curve
for every $K(i,n)$.

For $x\notin D$, use the curves for the $P_j$ with $j\ge n$. On the
left of $x$ place the even-indexed curves in increasing order of $j$
towards $x$. On the right place the odd-indexed curves in increasing
order towards $x$, traversing each backwards in this direction.
On each side insert a connector between consecutive curves, traversing
it backwards on the right. On the left, for example, the first curve
ends at a right mark of some $i$, and the next starts at a left mark
of some $j$, so we use the connector from $i$ to $j$.

The old curves are disjoint because their sets of centres are disjoint.
Each connector uses only the two free parts at its joins. At a curve
with both ends joined, the two free parts are disjoint even when the
two marks belong to the same centre. Thus only consecutive pieces meet,
and only at the intended mark. The outermost marks remain free on their
outer sides. Neither side meets $x$.

Parametrise each side from its outer mark towards $x$ on $[0,1)$,
putting successive pairs of a curve and the following connector on
$$
\left[1-\frac{1}{k+1},\,1-\frac{1}{k+2}\right]
\qquad(k=0,1,\ldots).
$$
Use linear changes of parameter on each half of such an interval.
Complete each side at parameter $1$ by $x$, then put the two sides on
the two halves of $[0,1]$ with $x$ at the midpoint. This gives the
required curves.

*Compatibility of the charts.* At points on the circles prescribe
the neighbourhoods from the circles. At each centre $x$ prescribe
as a neighbourhood base the images of open intervals about $1/2$
inside the curve for $K(x,0)$. Using any $K(x,n)$ gives the same
neighbourhoods. At a nonisolated centre a set is a neighbourhood
precisely when it contains the centre and all sufficiently late
curve-connector pairs on each side. Passing from $0$ to $n$ deletes
only finitely many such pairs, keeping the parity fixed.

At every interior point of every curve, images of small open intervals
about its parameter give precisely the prescribed neighbourhoods.
Indeed, at the middle this is the preceding observation. Within old
curves it follows by induction. Within connectors it follows from the
circle coordinates, and at each join the two pieces together follow
the two sides of the mark in $A$. For a curve through a single centre
the same verification away from the middle uses just $L_i$ and $R_i$.

Declare a set open if it contains a prescribed neighbourhood of each
of its points. This defines a topology since each prescription is closed
under finite intersections and enlargement. The image of every open
subinterval of a curve's interior is open by the compatibility just
proved. Conversely the inverse image of an open set in such an interval
is open, by the neighbourhood description at each parameter. The curves
are injective, so these are real charts. The same test keeps the circles
open and preserves their topologies.

*The closed copy.* The complement of the centres is $A\cup B$, open
and compact. Every neighbourhood of a centre $x$ contains all the
centres of some $K(x,n)$, by the two tails or the singleton construction.
Conversely the curve for $K(x,n)$ is a neighbourhood of $x$ and meets
the centres in exactly $K(x,n)$. This proves that the centres have
their original topology.

*Density, connectedness and cut points.* By well-founded induction every
$K(x,n)$ contains a point of $D$. Thus any nonempty open set contained
in the centres would contain a relatively isolated centre, which would
then be isolated in $Y$. A real chart rules this out. Hence $A\cup B$
is dense.

Suppose $X$ is nonempty. Then $D$ is nonempty, so the two circles
meet along an open interval. Their union is connected and dense, so
$Y$ is connected. It cannot be Hausdorff, since the proper dense
compact subset $A\cup B$ would be closed. Each point is closed by
the real charts. After deleting any one point, the remainder of
each circle is still connected, and the common interval still contains
a point. Their union remains dense in the open complement of the
deleted point. This complement is therefore connected.

*Passing from $X$ to $Y$.* For compactness, countable compactness and
the Lindelöf property, restrict a cover to $X$ and add finitely many
members covering $A\cup B$. For countable spread and hereditary
separability use the decomposition into $X,A,B$. A discrete subset
meets each piece in a countable set. For any subspace, the union of
countable dense sets in its three traces is countable and dense in it.
Here both circles are second countable, so each has countable spread
and is hereditarily separable.

*Passing from $Y$ to $X$.* Compactness, countable compactness and the
Lindelöf property pass to the closed copy of $X$ by adjoining its
complement to a lifted open cover. Countable spread and hereditary
separability pass to all subspaces. $\blacksquare$
