---
name: Torsion-free fundamental groups for collectionwise Hausdorff locally relatively compact T₀ spaces with a countable dispersion set
kind: implication
hypotheses: [t0, locally-relatively-compact, collectionwise-hausdorff, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseDispersion.torsionFree_localCompact
---
## Statement

Let $X$ be a [locally relatively compact](../properties/locally-relatively-compact.md)
[$T_0$](../properties/t0.md) space.
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and admits a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each point closure is a closed subset of a compact neighbourhood
closure, so it is compact. Thus it
[contains a closed point](locally-relatively-compact-t0-not-empty-space-property-implies-has-closed-point.md)
by $T_0$.
Apply the [compact support criterion for torsion in fundamental groups](compact-curves-torsion-free.md). $\blacksquare$
