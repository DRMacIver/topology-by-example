---
name: 'Finite generation of integral homology from the fundamental group in pseudonormal spaces with compact point closures, a countable dispersion set and a countable homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, countable-homeomorphism-group, has-countable-dispersion-set, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_homology
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_countable (.inr h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose the [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

Every class of indistinguishable points is
[countable](countable-homeomorphism-group-finite-inseparable-points.md) by the hypothesis on homeomorphisms.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
Homotopy equivalence preserves path connectedness and fundamental
groups. Thus $Y$ has [finitely generated homology](unique-limits-dispersion-fg-pi-homology.md).
By homotopy invariance the same holds for $X$. $\blacksquare$
