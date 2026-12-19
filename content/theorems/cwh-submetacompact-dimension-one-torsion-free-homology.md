---
name: Torsion-free homology for collectionwise Hausdorff submetacompact T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, submetacompact, collectionwise-hausdorff, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseOne.homology_submeta
---
## Statement

Let $X$ be a [submetacompact](../properties/submetacompact.md) [$T_0$](../properties/t0.md) space.
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Each point has [compact closure](t0-submetacompact-nonempty-implies-has-closed-point.md).
This closure contains a closed point since it is $T_0$.
Apply the [compact support criterion for torsion in homology](compact-curves-torsion-free-homology.md). $\blacksquare$
