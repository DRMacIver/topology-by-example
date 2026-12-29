---
name: The Euler characteristic
order: 10
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.euler
---
## Statement

With $b_2(B)$ the second rational Betti number of the
[reflected base](../../reflected-power-bundle/results/base.md),
$$
273\chi(E)=-122|A_{17}|\bigl(2+b_2(B)\bigr).
$$

## Proof

Take the [triangle complexes](../../../theorems/triangle-product-homology.md)
of the three planes. Their augmented product complex is exact
by the same tensor contraction as for two planes. The action
on product cells is free since any stabiliser would fix a point
in the product. The alternating count of the $T$-orbits therefore
computes $\chi(E)$ by the
[orbit complex](../../../theorems/aspherical-orbit-complex.md).

Above each $\Pi$-orbit of cells in the first two planes, choose
one representative. Its stabiliser in $\Pi$ is trivial, so there
is precisely one orbit of product cells for each $K$-orbit of cells
in the last plane, where $K=\ker\mu$. Thus the alternating sum is
the product of the two alternating sums. The first is
$\chi(B)=2+b_2(B)$.

Put $N=|A_{17}|$. There are $2N$ chambers in the last plane
modulo $K$, since there are two parities and $[D':K]=N$.
There are $3N$ edges, one of each type at each even chamber.
A vertex of order $n$ lies in $n$ even chambers. These remain
distinct modulo $K$ since $\mu$ [preserves that order](labels.md).
Thus there are $N/n$ vertices of each type. The second alternating
sum is
$$
N\left(\frac13+\frac17+\frac1{13}-3+2\right)
=-\frac{122N}{273},
$$
which gives the formula. $\blacksquare$
