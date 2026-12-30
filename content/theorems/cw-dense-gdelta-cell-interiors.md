---
name: Two dense sets detecting the interiors of cells
kind: general
concerns:
  properties: [cw-complex, volterra, weakly-volterra]
status: lean
lean: TopologyByExample.CWComplexes.cw_dense_gdelta_inter_cell_interiors
---
## Statement

Fix a cell structure on a [CW-complex](../properties/cw-complex.md) $X$.
Let $O$ be the union of the interiors in $X$ of its open cells. There
are two dense $G_\delta$ subsets of $X$ whose intersection is exactly $O$.

## Proof

In every open cell take the images under its characteristic map of
the spheres of radii $1-2^{-k}$ in the open unit ball, for $k=1,2,\ldots$.
Let $A$ be the union over all cells of the images for odd $k$, and
$B$ the corresponding union for even $k$. They are disjoint since the
open cells partition $X$ and each map is injective on the open ball.

To see that $A$ is a $G_\delta$, look at its complement in a single
open cell. In the open ball the odd radii have no accumulation
point below $1$, so the part of the ball left after removing the odd
spheres is open. It is a countable union of compact sets, as is its
image. Write the part of each open cell outside $A$ in this way.
For each fixed index the union of the corresponding compact sets over
all cells is closed. Indeed, in any closed cell it meets only finitely
many open cells, so its trace there is closed. Now use the weak
topology. Thus $X\setminus A$ is an $F_\sigma$. The same holds for
$X\setminus B$.

Every open set meeting the image of a boundary sphere meets both
$A$ and $B$, by approaching a boundary point along a radius. If an
open set misses all boundary images, its intersection with each open
cell is open in $X$. The inverse image of that intersection in the
corresponding closed ball is open, and in every other ball it is
empty. Hence the open set lies in $O$.

It follows that $A\cup O$ and $B\cup O$ are dense. They are still
$G_\delta$ sets since $O$ is open, and their intersection is $O$.
$\blacksquare$
