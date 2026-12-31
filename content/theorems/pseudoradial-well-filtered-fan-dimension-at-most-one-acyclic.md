---
name: 'Acyclicity from trivial first homology for coherent well-filtered $R_0$ spaces of dimension at most one with pseudoradiality and countable fan tightness'
kind: implication
hypotheses: [dim-at-most-one, r0, well-filtered, coherent, pseudoradial, countable-fan-tightness, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.CurveQuotientTests.Conclusion.acyclic
lean_proof: >-
  @TopologyByExample.CurveQuotientTests.Conclusion.acyclic X t h7 h8 h9 (@TopologyByExample.CurveQuotientTests.filtered X t h1 h2 h3 h4 h5 h6)
---
## Statement

Let $X$ be [coherent](../properties/coherent.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and [pseudoradial](../properties/pseudoradial.md)
with [countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [nonempty](../properties/empty-space-property.md),
[path connected](../properties/path-connected.md) and has
[trivial first homology](../properties/trivial-first-homology.md),
then it is [acyclic](../properties/acyclic.md).

## Proof

Apply the [fan tightness test on the quotient](well-filtered-fan-tightness-curve-test.md).
The integral homology groups in degrees at least two therefore vanish.
The first vanishes by hypothesis, and nonempty path connectedness
gives vanishing of reduced homology in degree zero. $\blacksquare$
