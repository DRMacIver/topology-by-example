---
name: Euler characteristic of a flat bundle with cellular action
kind: general
concerns:
  properties: [cw-complex, compact, euler-characteristic-zero]
status: lean
lean: TopologyByExample.FlatBundle.finite
---
## Statement

Let $X$ be a compact [CW complex](../properties/cw-complex.md)
and let $p\colon U\to X$ be a covering given by a free action of
a group $\Gamma$. Thus $X$ is the orbit space and each point of $U$
has a neighbourhood disjoint from all its nonidentity translates.

Let $F$ be a finite CW complex with chosen characteristic disks.
Suppose $\Gamma$ acts on $F$ by homeomorphisms preserving the
dimension of the open cell containing each point.
Then the diagonal quotient $E=(U\times F)/\Gamma$ admits a CW
structure and its Euler characteristic is
$$
\chi(E)=\chi(X)\chi(F).
$$

## Proof

The orbit projection is open. Points over distinct base points are
separated by pulling back disjoint neighbourhoods in $X$. For distinct
points over the same base point, choose representatives $(u,y)$ and
$(u,z)$. Multiply a neighbourhood of $u$ disjoint from its nonidentity
translates by disjoint neighbourhoods of $y$ and $z$, respectively.
The two products have disjoint images in $E$, proving Hausdorffness.

The base has only finitely many cells by compactness.
Lift one characteristic disk for each cell of $X$ to $U$. Pair each
lifted disk with each characteristic disk of $F$ and project the product
to $E$. These products are disks of dimension the sum of the two cell
dimensions. Their interior images partition $E$. Indeed, each orbit
has a unique representative whose first coordinate lies in one of
the chosen lifted open cells, since the action on $U$ is free and
transitive on each fibre of $p$. The two interior coordinates are
therefore unique.

On the boundary at least one coordinate falls into a lower-dimensional
cell. Changing representatives to return to a chosen lift preserves
the fibre cell dimension, so the sum of the dimensions drops. Each
interior maps homeomorphically to its image, since the closed disk
maps onto its image by a closed map with singleton fibres over the
open cell. The weak topology follows from the finite covering by
closed disk images. Counting the product
cells with signs gives
$$
\sum_{c,e}(-1)^{\dim c+\dim e}
=\left(\sum_c(-1)^{\dim c}\right)
 \left(\sum_e(-1)^{\dim e}\right)
=\chi(X)\chi(F).
$$
$\blacksquare$
