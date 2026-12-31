---
name: 'Acyclicity from trivial first homology for first countable $R_0$ spaces of dimension at most one'
kind: implication
hypotheses: [dim-at-most-one, r0, first-countable, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.CurveQuotientTests.Conclusion.acyclic
lean_proof: >-
  @TopologyByExample.CurveQuotientTests.Conclusion.acyclic X t h4 h5 h6 (@TopologyByExample.CurveQuotientTests.first X t h1 h2 h3)
---
## Statement

Let $X$ be [first countable](../properties/first-countable.md)
and [$R_0$](../properties/r0.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [nonempty](../properties/empty-space-property.md),
[path connected](../properties/path-connected.md) and has
[trivial first homology](../properties/trivial-first-homology.md),
then it is [acyclic](../properties/acyclic.md).

## Proof

The Kolmogorov quotient is
[first countable](kolmogorov-quotient-first-countable.md) and
[$T_1$](kolmogorov-quotient-r0.md), so it has
[$G_\delta$ points](first-countable-t1-implies-gdelta-points.md).
Apply the [quotient criterion](gdelta-quotient-curve-test.md).
The integral homology groups in degrees at least two therefore vanish.
The first vanishes by hypothesis, and nonempty path connectedness
gives vanishing of reduced homology in degree zero. $\blacksquare$
