---
name: 'The $G_\delta$ property for weak Hausdorff spaces with countable fan tightness, a σ-locally finite network and compact neighbourhood closures'
kind: implication
hypotheses: [weak-hausdorff, countable-fan-tightness, sigma-locally-finite-network, locally-relatively-compact]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.local_compact
lean_proof: >-
  (@TopologyByExample.FanTightness.ClosedSequences.local_compact X t h2 h3
  (@TopologyByExample.FanTightness.ClosedSequences.of_weak X t h1) h4).1
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md).
Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

By [weak Hausdorffness](weak-hausdorff-closed-sequences.md),
every converging sequence with its limit is closed.
Each point has a neighbourhood with compact, hence countably compact,
closure. Apply the [closed set test](fan-tightness-network-closed-gdelta.md).
$\blacksquare$
