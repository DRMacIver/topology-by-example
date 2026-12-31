---
name: 'Torsion-free fundamental groups for coherent well-filtered $R_0$ spaces of dimension at most one with pseudoradiality and countable fan tightness'
kind: implication
hypotheses: [dim-at-most-one, r0, well-filtered, coherent, pseudoradial, countable-fan-tightness]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CurveQuotientTests.filtered
lean_proof: >-
  (@TopologyByExample.CurveQuotientTests.filtered X t h1 h2 h3 h4 h5 h6).2.1
---
## Statement

Let $X$ be [coherent](../properties/coherent.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and [pseudoradial](../properties/pseudoradial.md)
with [countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Apply the [fan tightness test on the quotient](well-filtered-fan-tightness-curve-test.md). $\blacksquare$
