---
name: 'Acyclicity from trivial first homology for pseudoradial spaces of dimension at most one with unique sequential limits and countable fan tightness'
kind: implication
hypotheses: [dim-at-most-one, pseudoradial, countable-fan-tightness, unique-sequential-limits, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.CurveQuotientTests.Conclusion.acyclic
lean_proof: >-
  @TopologyByExample.CurveQuotientTests.Conclusion.acyclic X t h5 h6 h7 (@TopologyByExample.CurveQuotientTests.fan X t h1 h4 h2 h3)
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [nonempty](../properties/empty-space-property.md),
[path connected](../properties/path-connected.md) and has
[trivial first homology](../properties/trivial-first-homology.md),
then it is [acyclic](../properties/acyclic.md).

## Proof

Apply the [compact curve test from fan tightness](pseudoradial-fan-tightness-curve-test.md).
The integral homology groups in degrees at least two therefore vanish.
The first vanishes by hypothesis, and nonempty path connectedness
gives vanishing of reduced homology in degree zero. $\blacksquare$
