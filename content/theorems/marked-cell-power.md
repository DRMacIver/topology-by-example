---
name: A marked top cell in a finite power
kind: general
concerns: {properties: [cw-complex, compact]}
status: lean
lean: TopologyByExample.CWConnectedSum.Marked.power
---
## Statement

Suppose $X$ has a finite decomposition into cells with
characteristic disks, boundaries mapping into lower-dimensional
cells. Suppose a chosen cell has largest dimension $d$ and some
point on the boundary of its disk maps to a vertex. Then $X^k$
has such a decomposition with a chosen cell of dimension $kd$
for every positive integer $k$.

## Proof

Use the maximum norm so that a product of closed disks is a
closed disk, with interior the product of their interiors.
Take the products of the characteristic maps. The interiors
still parametrise disjoint cells covering the space. Each
point on the boundary of a product disk is on the boundary in
at least one factor. The dimension drops there and cannot
increase in any other factor. Dimensions add, so the product
of the chosen cells has the largest dimension $kd$. Taking the
chosen boundary point in every coordinate gives a boundary
point mapping to a product of vertices. $\blacksquare$
