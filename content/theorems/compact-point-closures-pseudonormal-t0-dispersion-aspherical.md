---
name: 'Asphericity in pseudonormal T₀ spaces with compact point closures and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.CurveRank.Reduction.aspherical
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.aspherical
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_t0 (.inr h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Indistinguishability classes are singletons by the $T_0$ axiom.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The [higher homotopy groups of $Y$ vanish](unique-limits-dispersion-aspherical.md).
They agree with those of $X$ under this equivalence. $\blacksquare$
