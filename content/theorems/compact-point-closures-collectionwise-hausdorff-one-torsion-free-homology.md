---
name: 'Torsion-free homology for collectionwise Hausdorff T₀ spaces with compact point closures in dimension at most one'
kind: implication
hypotheses: [compact-point-closures, t0, collectionwise-hausdorff, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CompactCurveTests.homology
lean_proof: >-
  TopologyByExample.CompactCurveTests.homology (.inl h3) (.inl h4)
  (TopologyByExample.CompactPointClosures.points h1)
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

Every point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
With collectionwise Hausdorffness and the dimension bound,
this gives the hypotheses of the
[compact curve criterion](compact-curves-torsion-free-homology.md). $\blacksquare$
