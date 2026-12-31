---
name: 'From finitely generated fundamental groups to finitely generated homology for coherent well-filtered $R_0$ spaces of dimension at most one with pseudoradiality and countable fan tightness'
kind: implication
hypotheses: [dim-at-most-one, r0, well-filtered, coherent, pseudoradial, countable-fan-tightness, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveQuotientTests.Conclusion.generated
lean_proof: >-
  @TopologyByExample.CurveQuotientTests.Conclusion.generated X t h7 h8 (@TopologyByExample.CurveQuotientTests.filtered X t h1 h2 h3 h4 h5 h6)
---
## Statement

Let $X$ be [coherent](../properties/coherent.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and [pseudoradial](../properties/pseudoradial.md)
with [countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

Apply the [fan tightness test on the quotient](well-filtered-fan-tightness-curve-test.md).
This gives vanishing of the integral homology groups above degree one.
In the nonempty case $H_0$ is infinite cyclic and $H_1$ is the
abelianisation of a finitely generated group. The empty space has zero
ordinary homology. $\blacksquare$
