---
name: 'Arcs using three coordinates'
status: lean
lean: TopologyByExample.DirectionalInterval.arc_in_box
order: 7
---
## Statement

Let $x,y$ belong to a product of blocks and let $i,j,k$ be distinct
coordinates with $x_i\ne y_i$. Then an arc from $x$ to $y$ lies in
that product.

## Proof

Use the two real levels in coordinates $j,k$ as the projection to
the plane. Write $P,Q$ for the projections of $x,y$. We construct
a path projecting onto three straight pieces from $P$ through
$A,B$ to $Q$.

*Choosing the corners.* In either coordinate we may leave a label
towards any interior level strictly on an allowed side, taking
ordinary labels after departure. Such levels contain an interval,
even for an inward endpoint. Choose the two coordinates of $A$ in
these intervals for $x$, avoiding $P_1,Q_1$ in the first coordinate.
Choose $B_1$ in its allowed interval for $y$ different from $A_1$.
Then $B_2$ can be chosen in its allowed interval avoiding the lines
$PA$ and $QA$. Each line excludes at most one value. This works
also when $P=Q$.

*Lifting the polygon.* On the first and last pieces move only in
$j,k$, leaving $x$ and approaching $y$ along the chosen directions.
Use ordinary labels for the two coordinates on the middle piece.
In every other coordinate traverse a [path in its block](paths.md)
from $x$ to $y$ during that middle piece.

The real projection is injective on each piece, and consecutive
pieces meet only at their common endpoint because the directions
turn at each corner. The first and last pieces have distinct
constant values $x_i,y_i$ in coordinate $i$. Their singletons
are [closed](../values/t1.md). The
[three-piece criterion](three-pieces.md) gives an embedding. $\blacksquare$
