---
name: 'Acyclicity from trivial first homology for $G_\delta$ spaces of dimension at most one'
kind: implication
hypotheses: [dim-at-most-one, gdelta-space, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.CurveQuotientTests.Conclusion.acyclic
lean_proof: >-
  @TopologyByExample.CurveQuotientTests.Conclusion.acyclic X t h3 h4 h5 (@TopologyByExample.CurveQuotientTests.gdelta X t h1 h2)
---
## Statement

Let $X$ be a [$G_\delta$ space](../properties/gdelta-space.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [nonempty](../properties/empty-space-property.md),
[path connected](../properties/path-connected.md) and has
[trivial first homology](../properties/trivial-first-homology.md),
then it is [acyclic](../properties/acyclic.md).

## Proof

A $G_\delta$ space is [$R_0$](gdelta-space-implies-r0.md). Its
Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md) and
[a $G_\delta$ space](kolmogorov-quotient-gdelta-space.md). The singletons
are therefore $G_\delta$. Apply the
[quotient criterion](gdelta-quotient-curve-test.md).
The integral homology groups in degrees at least two therefore vanish.
The first vanishes by hypothesis, and nonempty path connectedness
gives vanishing of reduced homology in degree zero. $\blacksquare$
