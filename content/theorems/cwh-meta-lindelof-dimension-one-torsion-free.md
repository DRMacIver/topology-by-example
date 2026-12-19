---
name: Torsion-free fundamental groups for collectionwise Hausdorff countably metacompact meta-Lindelöf T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, meta-lindelof, countably-metacompact, collectionwise-hausdorff, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseOne.torsionFree_meta
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [$T_0$](../properties/t0.md) space.
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The point closures are countably compact. Meta-Lindelöfness makes
them [compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
so each contains a closed point by $T_0$.
Apply the [compact support criterion for torsion in fundamental groups](compact-curves-torsion-free.md). $\blacksquare$
