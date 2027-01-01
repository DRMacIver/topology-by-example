---
name: 'Torsion-free integral homology in pseudonormal T₀ spaces with compact point closures and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, has-countable-dispersion-set]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveRank.Reduction.torsionFreeHomology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.torsionFreeHomology
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_t0 (.inr h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

Indistinguishability classes are singletons by the $T_0$ axiom.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The [integral homology of $Y$ is torsion-free](unique-limits-dispersion-torsion-free-homology.md).
The equivalence induces an isomorphism in each degree. $\blacksquare$
