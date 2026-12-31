---
name: '$G_\delta$ points in pseudoradial spaces with unique sequential limits, countable fan tightness and a σ-locally finite network'
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits, countable-fan-tightness, sigma-locally-finite-network]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.point
lean_proof: >-
  @TopologyByExample.FanTightness.ClosedSequences.point X t h3 h4
  (@TopologyByExample.FanTightness.ClosedSequences.of_pseudo X t h1 h2)
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Suppose $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
and [a σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

By [pseudoradiality and uniqueness](pseudoradial-us-closed-sequences.md),
every converging sequence with its limit is closed.
Apply the [network test](fan-tightness-network-compact-gdelta.md) to
each singleton, which is compact. $\blacksquare$
