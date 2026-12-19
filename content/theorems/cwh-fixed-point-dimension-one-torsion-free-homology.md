---
name: Torsion-free homology for collectionwise Hausdorff spaces with the fixed point property of dimension at most one
kind: implication
hypotheses: [fixed-point-property, collectionwise-hausdorff, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseOne.homology_fixed
---
## Statement

Let $X$ be a space with the [fixed point property](../properties/fixed-point-property.md).
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

The fixed point property gives every point a
[closed specialisation](fixed-point-property-closed-specialization.md).
Apply the [compact support criterion for torsion in homology](compact-curves-torsion-free-homology.md). $\blacksquare$
