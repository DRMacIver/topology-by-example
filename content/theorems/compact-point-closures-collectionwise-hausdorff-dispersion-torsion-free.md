---
name: 'Torsion-free fundamental groups for collectionwise Hausdorff T₀ spaces with compact point closures and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, t0, collectionwise-hausdorff, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CompactCurveTests.torsionFree
lean_proof: >-
  TopologyByExample.CompactCurveTests.torsionFree (.inl h3) (.inr h4)
  (TopologyByExample.CompactPointClosures.points h1)
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Every point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
With collectionwise Hausdorffness and the dispersion set,
this gives the hypotheses of the
[compact curve criterion](compact-curves-torsion-free.md). $\blacksquare$
