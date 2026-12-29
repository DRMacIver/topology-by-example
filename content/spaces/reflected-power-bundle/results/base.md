---
name: The base of the bundle
order: 2
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.base_geometry
---
## Statement

The projection $U\to B$ is a covering with perfect deck group
$\Pi$. The base is a compact CW complex with torsion-free
integral homology, zero odd groups and fourth group $\mathbb Z$.
Its Euler characteristic is $2+b_2(B)$.

## Proof

Both labels defining $\Pi$ are onto. The
[perfectness argument](../../../theorems/triangle-fibre-product-perfect.md)
uses the involutory lift of the double transposition in the first
triangle group and applies with the [new label](labels.md) on
the second. The full product of reflection groups contains
$\Pi$ with finite index, since the even groups have index two
and equality of labels imposes a condition in a finite group.

Every element of an even triangle group fixing a point is
conjugate to a [power of a vertex rotation](../../../theorems/triangle-group-torsion.md).
If an element of $\Pi$ fixes a point in $U$, its common label
has order dividing one entry in each of $(2,17,55)$ and
$(3,7,13)$. These entries are coprime. The label is trivial,
and the rotations have their full orders in the labels, so
both components are trivial. The action is
[properly discontinuous](../../../theorems/triangle-group-proper.md)
and free. Thus $U\to B$ is a covering, universal since $U$
is contractible.

The product tiling has finitely many $\Pi$-orbits of cells.
A cell stabiliser must fix its centre, hence is trivial. The
[product cells](../../triangle-fibre-product-manifold/cw-complex.md)
give a finite CW structure on the quotient. The two projections
of $\Pi$ into the reflection groups now satisfy the
[triangle product homology theorem](../../../theorems/triangle-product-homology.md).
The [Euler characteristic formula](../../../theorems/triangle-product-euler.md)
follows from the integral homology groups. $\blacksquare$
