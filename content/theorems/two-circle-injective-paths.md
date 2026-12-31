---
name: 'Two-circle spaces with infinitely many Hausdorff centres are injectively path connected'
kind: general
concerns:
  properties: [injectively-path-connected, t2, locally-one-euclidean]
status: lean
lean: TopologyByExample.HalfLineBridges.Paths.injective_paths
---
## Statement

Let the space $X$ of centres in the
[two-circle construction](two-circle-real-charts.md) be infinite and
[Hausdorff](../properties/t2.md). Place the intervals of each circle
inside a punctured circle parametrised by $\mathbb R$, translating their
coordinates by distinct nonnegative multiples of $8$. Then the resulting
space is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Use the notation of the construction. Call an isolated centre $i$ a *leaf*
and $L_i,R_i$ its two *blocks*. The omitted point of each punctured
circle is its *pole*.
Every basic set contains a leaf by well-founded descent, so there are
infinitely many leaves since $X$ is infinite and Hausdorff.

Inside the first circle $A$ we use increasing and decreasing paths,
occasionally choosing a different limit at an endpoint. The following
rules follow directly from the identifications.

* At the low end of $L_i$ or $R_i$, one can start at the leaf $i$
  and move upwards.
* When moving upwards to $c_j$ in $R_i$ or to $c_i$ in $L_j$, one
  can end at the junction $q_{ij}$. Thus a path can turn from
  increasing to decreasing by taking the junction and leaving it
  along the other block. The points at the cuts in $A$ are
  omitted.
* Write $g_{ij}$ for the lower endpoint of $J_{ij}$ in $B$, at
  coordinate $-1$ of its translate. From $g_{ij}$ one may enter $R_i$
  just above $a_j$ and move upwards. Equivalently, one may descend
  to $a_j$ in $R_i$ and end at $g_{ij}$.

Each rule specifies a one-sided limit of the path on an open
interval. Assigning that limit at the endpoint gives a continuous
path. Each new endpoint lies outside $A$, so a path starting there
may even make one full turn in $A$ to the point with the starting
coordinate, without repeating a point.

**Two centres.** Take disjoint basic sets about them. Within their
[defining curves](two-circle-real-charts.md), go from the first centre
to its right mark in $R_i$, and from the other to its left mark in
$L_j$. The pieces are disjoint. Complete the path with the
connector through $q_{ij}$. Both curves leave the necessary parts
of the blocks free, including the junction, so only consecutive
pieces meet and only at the joins.

**A centre and a junction $q_{ij}$.** From $i$ go straight up $R_i$
to the junction. From another centre, first reach $i$ as above,
choosing a basic set missing $i$ and entering $i$ along $L_i$.
The final passage up $R_i$ is disjoint from this route except at
$i$, since $R_i$ and $q_{ij}$ are both assigned to $i$.

**A nonisolated centre $x$ and a point of $A$ or a point $g_{kl}$.**
For $A$ use the coordinate of the target, treating the omitted pole
as the low end $-\infty$ of its punctured-circle chart. For $g_{kl}$
take the coordinate of $a_l$ in $R_k$ as the target coordinate.

Reserve a block $L_j$ entirely above the target. Take a basic set
at $x$ so small that both blocks of every leaf in it lie above
$L_j$. Only finitely many labels must be avoided and $x$ is not a
leaf. Travel to the right mark of the basic set in some $R_i$,
continue to $q_{ij}$ and turn down $L_j$. Continue down through the
first circle to the target, using the third rule if it is $g_{kl}$.
All portions of $A$ traversed before the turn lie above $L_j$, so
the descent is disjoint from the earlier path except at the turn.

**A leaf $i$ and a point of $A$ or a point $g_{kl}$.** A point of
$A$ can be reached by starting on $L_i$ and going upwards around
$A$ as far as needed. For $g_{kl}$ let $H,H'$ be the two blocks
of $i$ in order of increasing position. We must arrive at $a_l$
in $R_k$ from above.

* If $R_k$ lies before $H$, start in $H'$, turn through $q_{ii}$
  into $H$ and descend to the target.
* Otherwise start in $H$. Choose a leaf $j$ with $d(j)>d(l)$ and
  both blocks above $R_k$. Turn into the opposite type
  of block of $j$, using $q_{ij}$ if $H=R_i$ and $q_{ji}$ if
  $H=L_i$. Descend to the target. The ascent lay below the target
  coordinate even if $H=R_k$, because it used only coordinates
  strictly less than $c_j\le a_l$.

In both cases the increasing and decreasing portions do not meet.

**Remaining pairs.** Points of the same circle are joined by an
arc. A junction and a point of $A$ can be joined by starting at
the junction and going downwards around $A$.

It remains to start at a point of $B$ outside $A$ and the junctions
and reach a centre or $A$. Go forwards in the punctured-circle
coordinate of $B$ to the first $g_{ij}$ at or above the starting
coordinate. Again use $-\infty$ for its pole. The choice exists
because the intervals $J_{kl}$ are unbounded above and locally
finite. This initial segment misses all $J_{kl}$, hence misses $A$,
the junctions and the centres. From $g_{ij}$ continue along one
of the constructed paths to a centre, or go upwards around $A$ to
any prescribed point there. After $g_{ij}$ these paths use only
$A$, centres and junctions, so cannot return to the initial
segment. If already at $g_{ij}$, omit the initial segment.
$\blacksquare$
