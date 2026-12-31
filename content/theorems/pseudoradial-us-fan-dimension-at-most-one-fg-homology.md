---
name: 'From finitely generated fundamental groups to finitely generated homology for pseudoradial spaces of dimension at most one with unique sequential limits and countable fan tightness'
kind: implication
hypotheses: [dim-at-most-one, pseudoradial, countable-fan-tightness, unique-sequential-limits, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveQuotientTests.Conclusion.generated
lean_proof: >-
  @TopologyByExample.CurveQuotientTests.Conclusion.generated X t h5 h6 (@TopologyByExample.CurveQuotientTests.fan X t h1 h4 h2 h3)
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

Apply the [compact curve test from fan tightness](pseudoradial-fan-tightness-curve-test.md).
This gives vanishing of the integral homology groups above degree one.
In the nonempty case $H_0$ is infinite cyclic and $H_1$ is the
abelianisation of a finitely generated group. The empty space has zero
ordinary homology. $\blacksquare$
