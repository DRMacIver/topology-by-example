---
name: Three-torsion in fifth homology
order: 10
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.fifth
---
## Statement

The group $H_5(E;\mathbb Z)$ contains an element of order three.

## Proof

Cross the [order-three class](marking.md) of $B'=U/K$ with
a generator of [$H_4(M;\mathbb Z)$](../../triangle-fibre-product-manifold/results/integral-homology.md).
The integral homology groups of $M$ are free, since they are
torsion-free and finitely generated. Crossing with this generator
has a [left inverse](../../../theorems/cross-product-split.md).
The product class $z$ therefore has order three and
[projects to zero](../../../theorems/cross-product-first-projection.md)
in $B'$.

Fix $m\in M$. Insert $v\in M$ at letter $2$ of the tuple,
using $m$ in the other slots. This defines a map
$j\colon B'\times M\to E$, since $K$ fixes letter $2$.
For each $i\in L$ choose $t_i\in\Pi$ carrying $i$ to $2$.
Consider the maps
$$
w_i\colon U\times M^L\to B'\times M,\qquad
w_i(u,v)=([t_i u]_K,v_i).
$$
The group $\Pi$ permutes these maps since
$t_i g t_{\rho(g)^{-1}i}^{-1}\in K$.
After insertion upstairs, the map $w_2$ is the quotient
$U\times M\to B'\times M$. For $i\ne2$ the image after
insertion is fixed by $e(b,v)=(b,m)$.

The [transfer for a permuted family](../../../theorems/permuted-family-transfer.md)
therefore gives $Tj_*=\mathrm{id}-e_*$. Since $e$ factors
through projection to $B'$, we have $Tj_*z=z$. The class
$j_*z$ is nonzero and killed by three. $\blacksquare$
