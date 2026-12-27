---
name: The infinite cyclic fundamental group
order: 2
status: lean
lean: TopologyByExample.CWConnectedSum.Projective.fundamentalGroup
---
## Statement

For every $z\in M$, the group $\pi_1(M,z)$ is isomorphic to $\mathbb Z$.

## Proof

Take the open sets $U,V$ of the [chart construction](charts.md).
Under the first projection $U$ is the plane minus its cell centre.
Push the nonzero disk parameters radially to the boundary, fixing
the boundary throughout. The homotopy descends across the attaching
map and gives a deformation retraction to $A$. Indeed the disk
with its centre removed and the lower skeleton still give a quotient
presentation of the punctured space, by restriction to an open
subspace. Taking the product with the compact interval preserves
that quotient presentation. The same argument retracts $V$ by
deformation to $B$. The overlap $U\cap V$ projects to the open
four-cell minus its centre and has the homotopy type of $S^3$.

The set $U$ is simply connected since $A$ is a two-sphere.
Consequently $\pi_1(V,q)\to\pi_1(M,q)$ is onto, where
$q=(x,(s_1,s_3))$. To see this, subdivide a loop at $q$ into paths
in the two open sets. Replace each excursion through $U$ between
successive visits to $V$ by a path with the same endpoints in the
path connected overlap. Each such replacement is a homotopy relative
to the endpoints by simple connectivity of $U$.

In $B=S^3\vee S^1$, [inclusion of the circle](../../../theorems/wedge-inclusion-fundamental-group.md)
induces an isomorphism on $\pi_1$ since the
[three-sphere is simply connected](../../three-sphere/simply-connected.md)
and the two joining points have ball neighbourhoods.
The composite inclusion of the circle into $M$ is therefore surjective
on fundamental groups. It has the retraction
$(a,(b_1,b_3))\mapsto b_1$, making it injective there as well.
Now use [the group of the circle](../../circle/results/fundamental-group.md)
and [change basepoint along a path](../connected.md). $\blacksquare$
