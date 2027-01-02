---
name: 'Finite fundamental groups from trivial first homology in spaces with compact point closures, countable separation in the quotient and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, has-countable-dispersion-set, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.finite_of_trivial
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.finite_of_trivial
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inr h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ having a countable dispersion set.
Since $H_1(X;\mathbb Z)=0$, the [circle criterion](curve-free-fundamental-groups.md)
gives free fundamental groups. Every path component has vanishing
first integral homology, since its singular chain complex is a direct
summand. Thus each free fundamental group has
[trivial abelianisation](degree-one-hurewicz.md). Its free basis is
empty, so the group is trivial. $\blacksquare$
