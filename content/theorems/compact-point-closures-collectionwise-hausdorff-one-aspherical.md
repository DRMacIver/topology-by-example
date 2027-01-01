---
name: 'Asphericity for collectionwise Hausdorff T₀ spaces with compact point closures in dimension at most one'
kind: implication
hypotheses: [compact-point-closures, t0, collectionwise-hausdorff, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.CompactCurveTests.aspherical
lean_proof: >-
  TopologyByExample.CompactCurveTests.aspherical (.inl h3) (.inl h4)
  (TopologyByExample.CompactPointClosures.points h1)
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Every point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
With collectionwise Hausdorffness and the dimension bound,
this gives the hypotheses of the
[compact curve criterion](compact-curves-aspherical.md). $\blacksquare$
