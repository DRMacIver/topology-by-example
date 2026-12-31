---
name: 'Torsion-free integral homology for first countable $R_0$ spaces of dimension at most one'
kind: implication
hypotheses: [dim-at-most-one, r0, first-countable]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveQuotientTests.first
lean_proof: >-
  (@TopologyByExample.CurveQuotientTests.first X t h1 h2 h3).2.2.1
---
## Statement

Let $X$ be [first countable](../properties/first-countable.md)
and [$R_0$](../properties/r0.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

The Kolmogorov quotient is
[first countable](kolmogorov-quotient-first-countable.md) and
[$T_1$](kolmogorov-quotient-r0.md), so it has
[$G_\delta$ points](first-countable-t1-implies-gdelta-points.md).
Apply the [quotient criterion](gdelta-quotient-curve-test.md). $\blacksquare$
