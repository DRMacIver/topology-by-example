---
name: 'A $G_\delta$ diagonal for pseudoradial spaces with unique sequential limits, countable fan tightness, a σ-locally finite network and compact neighbourhood closures'
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits, countable-fan-tightness, sigma-locally-finite-network, locally-relatively-compact]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.local_compact
lean_proof: >-
  (@TopologyByExample.FanTightness.ClosedSequences.local_compact X t h3 h4
  (@TopologyByExample.FanTightness.ClosedSequences.of_pseudo X t h1 h2) h5).2
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

By [pseudoradiality and uniqueness](pseudoradial-us-closed-sequences.md),
every converging sequence with its limit is closed.
Each point has a neighbourhood with compact, hence countably compact,
closure. Apply the [diagonal test](fan-tightness-network-diagonal.md).
$\blacksquare$
