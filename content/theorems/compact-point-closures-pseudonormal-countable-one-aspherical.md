---
name: 'Asphericity in pseudonormal spaces with compact point closures, dimension at most one and a countable homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, countable-homeomorphism-group, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.CurveRank.Reduction.aspherical
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.aspherical
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_countable (.inl h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Suppose the [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Every class of indistinguishable points is
[countable](countable-homeomorphism-group-finite-inseparable-points.md) by the hypothesis on homeomorphisms.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The [higher homotopy groups of $Y$ vanish](weak-hausdorff-dimension-one-aspherical.md).
They agree with those of $X$ under this equivalence. $\blacksquare$
