---
name: 'Arcs using two coordinates'
status: lean
lean: TopologyByExample.DirectionalInterval.arc_two_coordinates
order: 8
---
## Statement

Suppose $x,y$ lie in a product of blocks with coordinates $j\ne k$
and $x_j\ne y_j$. There is an arc from $x$ to $y$ in the product.

## Proof

Project to the real levels in coordinates $j,k$ and call the
projections $P,Q$.

*Distinct projections.* Put a coordinate of different levels first,
reversing the path if necessary so that $P_1<Q_1$. Choose
$P_1<u<v<Q_1$. Make the same three-piece polygon as in the
[construction with three coordinates](three-coordinates.md), choosing
$A_1<u$ and $B_1>v$. These restrictions still leave an interval of
choices on the required side at each point. In place of a third
coordinate use the first real level. The two outer pieces have
levels in the disjoint closed sets $(-\infty,u]$ and $[v,\infty)$.
The [three-piece criterion](three-pieces.md) applies.

*Coincident projections.* Write $P=Q=(t,w)$. Reverse the path if
necessary so that $x_j$ is one-sided. The level $t$ is interior,
since there are two different labels there. Choose $b$ strictly
on the side allowed by $x_j$ and $d$ strictly on the opposite
side, allowed by $y_j$. In the second coordinate choose $c$ on
the side allowed by $x_k$, $a$ strictly between $w$ and $c$, and
$e$ on a side allowed by $y_k$ sufficiently close to $w$ that $e$
and $w$ are on the same side of $c$. Use interior levels throughout
these choices. Draw the five successive segments
$$
(t,w),\ (t,a),\ (b,c),\ (d,c),\ (d,e),\ (t,w).
$$
On the first segment hold $x_j$ fixed. In the changing coordinates
use ordinary labels between the ends of each segment, departing
from and arriving at the prescribed labels on allowed sides.
Take ordinary labels at the intermediate corners except for the
retained $x_j$ at $(t,a)$. In all other coordinates follow
[paths in the blocks](paths.md) during the horizontal segment at
height $c$ and stay fixed before and after it.

Group the middle three segments as one path. Successive segments
turn, so meet only at their common corner. The horizontal segment at
$c$ misses both outer segments. The vertical segment at $d$ misses
the first two segments. The second and fifth segments are on opposite
sides of the line at $t$ apart from their endpoints on that line,
which differ because $a\ne w$. Thus the plane projection is injective
on each adjacent pair of the three grouped pieces.

On the first piece the $j$-th coordinate lies in the closed singleton
$\{x_j\}$. On the last piece it lies in the closed complement of the
sector of $x_j$, even at $y_j$. The
[three-piece criterion](three-pieces.md) again gives an embedding. $\blacksquare$
