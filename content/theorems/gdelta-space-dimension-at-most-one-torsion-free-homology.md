---
name: 'Torsion-free integral homology for $G_\delta$ spaces of dimension at most one'
kind: implication
hypotheses: [dim-at-most-one, gdelta-space]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveQuotientTests.gdelta
lean_proof: >-
  (@TopologyByExample.CurveQuotientTests.gdelta X t h1 h2).2.2.1
---
## Statement

Let $X$ be a [$G_\delta$ space](../properties/gdelta-space.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

A $G_\delta$ space is [$R_0$](gdelta-space-implies-r0.md). Its
Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md) and
[a $G_\delta$ space](kolmogorov-quotient-gdelta-space.md). The singletons
are therefore $G_\delta$. Apply the
[quotient criterion](gdelta-quotient-curve-test.md). $\blacksquare$
