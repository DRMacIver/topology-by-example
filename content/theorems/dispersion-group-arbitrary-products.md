---
name: The circle times an arbitrary countable Hausdorff group
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, has-countable-dispersion-set, finite-fundamental-group, countable]
  spaces: [circle]
status: lean
lean: TopologyByExample.DispersionCosets.countable_products_iff
---
## Statement

A Hausdorff space admits a
[topological group structure](../properties/admits-topological-group-structure.md),
has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and has [infinite fundamental group at some point](../properties/finite-fundamental-group.md)
if and only if it is homeomorphic to $S^1\times Y$ for a countable
Hausdorff topological group $Y$.

## Proof

*From the group to the product.* In the given group $G$ the path
component $H$ of the identity is a [circle](curve-group-circle-components.md).
It is therefore compact, closed and first countable. Since $G/H$ is a
[countable Hausdorff group](dispersion-group-countable-quotient.md),
the [product theorem](countable-index-closed-subgroup-product.md) gives
$G\cong H\times G/H$.

*From the product to the group.* The product carries the product group
structure. The countable Hausdorff group $Y$ is
[completely regular](admits-group-implies-completely-regular.md) and
hence [zero-dimensional](countable-completely-regular-implies-zero-dimensional.md).
If $D$ is a [countable dispersion set of the circle](../spaces/circle/has-countable-dispersion-set.md),
then $D\times Y$ is countable and its complement is totally disconnected
since both factors of that complement are. The
[fundamental group of the circle](../spaces/circle/finite-fundamental-group.md)
is infinite and is a [factor of the fundamental group of the product](product-finite-fundamental-group.md). $\blacksquare$
