---
name: 'Finite generation of homology for first countable $R_0$ spaces of dimension at most one'
kind: implication
hypotheses: [dim-at-most-one, r0, first-countable, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveQuotientTests.Conclusion.generated
lean_proof: >-
  @TopologyByExample.CurveQuotientTests.Conclusion.generated X t h4 h5 (@TopologyByExample.CurveQuotientTests.first X t h1 h2 h3)
---
## Statement

Let $X$ be [first countable](../properties/first-countable.md)
and [$R_0$](../properties/r0.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The Kolmogorov quotient is
[first countable](kolmogorov-quotient-first-countable.md) and
[$T_1$](kolmogorov-quotient-r0.md), so it has
[$G_\delta$ points](first-countable-t1-implies-gdelta-points.md).
Apply the [quotient criterion](gdelta-quotient-curve-test.md).
This gives vanishing of the integral homology groups above degree one.
In the nonempty case $H_0$ is infinite cyclic and $H_1$ is the
abelianisation of a finitely generated group. The empty space has zero
ordinary homology. $\blacksquare$
