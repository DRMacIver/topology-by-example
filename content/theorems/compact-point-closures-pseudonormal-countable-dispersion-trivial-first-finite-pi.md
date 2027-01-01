---
name: 'Finite fundamental groups from trivial first homology in pseudonormal spaces with compact point closures, a countable dispersion set and a countable homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, countable-homeomorphism-group, has-countable-dispersion-set, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.finite_of_trivial
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.finite_of_trivial
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_countable (.inr h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose the [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

Every class of indistinguishable points is
[countable](countable-homeomorphism-group-finite-inseparable-points.md) by the hypothesis on homeomorphisms.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
Since $H_1(X;\mathbb Z)=0$, the [circle criterion](curve-free-fundamental-groups.md)
gives free fundamental groups. Every path component has vanishing
first integral homology, since its singular chain complex is a direct
summand. Thus each free fundamental group has
[trivial abelianisation](degree-one-hurewicz.md). Its free basis is
empty, so the group is trivial. $\blacksquare$
