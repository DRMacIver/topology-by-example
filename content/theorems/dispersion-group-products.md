---
name: Products of the circle with a countable discrete space or the rationals
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, first-countable, has-countable-dispersion-set, finite-fundamental-group]
  spaces: [circle, circle-times-naturals, circle-times-rationals]
status: lean
lean: TopologyByExample.DispersionCosets.products_iff
---
## Statement

A [first countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md) space admitting a
[topological group structure](../properties/admits-topological-group-structure.md),
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [infinite fundamental group at some point](../properties/finite-fundamental-group.md),
is homeomorphic to one of the following spaces. Conversely, all the
listed spaces have these properties.

* $S^1\times D$ for a nonempty finite discrete space $D$.
* [The circle times the discrete natural numbers](../spaces/circle-times-naturals/index.md).
* [The circle times the rationals](../spaces/circle-times-rationals/index.md).

## Proof

*From the group to a product.* Write $G$ for the group and $H$ for
the path component of the identity. Then $H$ is a
[circle](dispersion-group-circle-components.md), hence closed, and
$G/H$ is [countable and Hausdorff](dispersion-group-countable-quotient.md).
By the [product theorem for a closed normal subgroup of countable index](countable-index-normal-subgroup-product.md),
$G$ is homeomorphic to $H\times G/H$.

The open quotient map takes a countable neighbourhood base at each
point to one at its image. Thus $G/H$ is
[second countable](countable-first-countable-implies-second-countable.md).
It is [regular](admits-group-implies-completely-regular.md) and therefore
[metrizable](regular-t2-second-countable-implies-metrizable.md).
If one point is isolated, translations show that all points are isolated,
giving one of the discrete factors. Otherwise
[Sierpiński's theorem](sierpinski-rationals-characterisation.md)
identifies $G/H$ with the rationals.

*From the products to the properties.* The second factor is a
[nonempty discrete group up to homeomorphism](discrete-nonempty-implies-admits-topological-group-structure.md)
or the [additive group of the rationals](../spaces/rationals/admits-topological-group-structure.md).
Together with [circle multiplication](../spaces/circle/admits-topological-group-structure.md)
this gives a [compatible group structure](product-admits-topological-group-structure.md).
Both factors are metrizable, so the
[product is metrizable](product-metrizable.md), hence Hausdorff and first countable.

The second factor is countable and totally disconnected. Taking its
product with a [countable dispersion set of the circle](../spaces/circle/has-countable-dispersion-set.md)
gives a [countable dispersion set of the product](product-cds-polish-clauses.md).
Since [the circle has infinite fundamental group](../spaces/circle/finite-fundamental-group.md),
the [product does as well](product-finite-fundamental-group.md). $\blacksquare$

In the forward direction it suffices that some fundamental group be
nontrivial. In a Hausdorff space with a countable dispersion set,
[every finite fundamental group is trivial](curve-no-circle-trivial-fundamental.md).
