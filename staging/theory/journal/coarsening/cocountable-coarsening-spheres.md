---
name: Dimension and fixed points of coarsened spheres
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [fixed-point-property, dim-at-most-one, compact, unique-sequential-limits, aspherical, sequential, weak-hausdorff]
status: lean
lean: TopologyByExample.CocountableAt.sphere
---
## Statement

Let $S^d$ be the unit sphere in $\mathbb R^{d+1}$ with $d\ge2$.
It has dimension greater than one and lacks the
[fixed-point property](../properties/fixed-point-property.md).
Its [cocountable coarsening](../operators/cocountable-coarsening.md)
at any point is compact of [dimension at most one](../properties/dim-at-most-one.md) with unique
sequential limits and the fixed-point property. It is neither
[aspherical](../properties/aspherical.md), [sequential](../properties/sequential.md) nor [weak Hausdorff](../properties/weak-hausdorff.md).

## Proof

The original sphere admits the fixed-point-free antipodal map
and contains a closed square in a coordinate chart, so its covering
dimension exceeds one. The coarsening is compact and
[preserves sequences and limits](cocountable-coarsening-sequential-input.md).
Use the [regular space dimension bound](cocountable-coarsening-regular-dimension.md),
the [Baire fixed-point criterion](cocountable-coarsening-baire-fixed-point.md)
and the [failure of weak Hausdorffness and sequentiality](cocountable-coarsening-weak-hausdorff-failure.md)
for nontrivial connected compact metrizable inputs.

The map from the $d$-cube to the sphere collapsing its boundary
cannot be nullhomotopic relative to the boundary. Such a homotopy
would descend to a nullhomotopy of the identity on $S^d$, since
the product of the collapse map with the interval identity is a
quotient map by compactness. The identity acts nontrivially on
[degree-$d$ integral homology](cocountable-coarsening-sphere-top-homology.md). The resulting nonzero homotopy class
survives by [preservation of homotopy groups](sequential-equivalence-homotopy-groups.md). $\blacksquare$
