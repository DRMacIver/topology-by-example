---
name: Torsion-free fundamental groups for collectionwise Hausdorff spaces with the fixed point property with a countable dispersion set
kind: implication
hypotheses: [fixed-point-property, collectionwise-hausdorff, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseDispersion.torsionFree_fixed
---
## Statement

Let $X$ be a space with the [fixed point property](../properties/fixed-point-property.md).
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and admits a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed point property gives every point a
[closed specialisation](fixed-point-property-closed-specialization.md).
Apply the [compact support criterion for torsion in fundamental groups](compact-curves-torsion-free.md). $\blacksquare$
