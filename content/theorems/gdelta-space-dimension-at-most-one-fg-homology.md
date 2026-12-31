---
name: 'Finite generation of homology for $G_\delta$ spaces of dimension at most one'
kind: implication
hypotheses: [dim-at-most-one, gdelta-space, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveQuotientTests.Conclusion.generated
lean_proof: >-
  @TopologyByExample.CurveQuotientTests.Conclusion.generated X t h3 h4 (@TopologyByExample.CurveQuotientTests.gdelta X t h1 h2)
---
## Statement

Let $X$ be a [$G_\delta$ space](../properties/gdelta-space.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

A $G_\delta$ space is [$R_0$](gdelta-space-implies-r0.md). Its
Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md) and
[a $G_\delta$ space](kolmogorov-quotient-gdelta-space.md). The singletons
are therefore $G_\delta$. Apply the
[quotient criterion](gdelta-quotient-curve-test.md).
This gives vanishing of the integral homology groups above degree one.
In the nonempty case $H_0$ is infinite cyclic and $H_1$ is the
abelianisation of a finitely generated group. The empty space has zero
ordinary homology. $\blacksquare$
