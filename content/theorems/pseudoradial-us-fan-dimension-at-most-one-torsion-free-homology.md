---
name: 'Torsion-free integral homology for pseudoradial spaces of dimension at most one with unique sequential limits and countable fan tightness'
kind: implication
hypotheses: [dim-at-most-one, pseudoradial, countable-fan-tightness, unique-sequential-limits]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveQuotientTests.fan
lean_proof: >-
  (@TopologyByExample.CurveQuotientTests.fan X t h1 h4 h2 h3).2.2.1
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Apply the [compact curve test from fan tightness](pseudoradial-fan-tightness-curve-test.md). $\blacksquare$
