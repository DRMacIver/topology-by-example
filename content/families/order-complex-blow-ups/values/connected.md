---
property: connected
value: true
status: lean
lean: TopologyByExample.BlowUp.Examples.connected
lean_proof: TopologyByExample.BlowUp.Examples.connected k r
---
The initial complexes
[$|I|$](../../../spaces/poincare-homology-sphere-minus-open-ball/acyclic.md),
[$|W|$](../../../spaces/wedge-two-acyclic-icosahedral-complexes/acyclic.md)
and [$|H|$](../../../spaces/higman-order-complex/acyclic.md)
are acyclic. Both
[$|D|$](../../../spaces/suspended-projective-plane/rationally-acyclic.md)
and [$|L|$](../../torsion-prisms/values/rational.md) are rationally
acyclic. The [order complex of a product](../../../theorems/order-complex-product.md)
realises to the product of the realisations, so every $|P|$ is
[rationally acyclic](../../../theorems/product-of-rationally-acyclic-spaces.md)
and in particular path connected.

For any such path-connected $|P|$ there are at least four unused
vertices. Thus [paths to a section](../../manifold-products/values/connected.md)
give path connectedness of $M$. Its complement of the centre $b(0)$
is path connected too. Indeed any point there can be joined in $M$
to the centre and the path first enters the punctured ball before
it reaches the centre. The punctured ball is path connected.

Over this complement [blow-down is a homeomorphism](../../../theorems/blow-up-down.md).
Every point of the exceptional divisor lies on a radius joining
it to the complement in $B$. Hence $B$ is path connected.
$\blacksquare$
