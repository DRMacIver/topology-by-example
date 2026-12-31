---
name: 'A $G_\delta$ diagonal for weak Hausdorff spaces with countable fan tightness, a σ-locally finite network and compact neighbourhood closures'
kind: implication
hypotheses: [weak-hausdorff, countable-fan-tightness, sigma-locally-finite-network, locally-relatively-compact]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.local_compact
lean_proof: >-
  (@TopologyByExample.FanTightness.ClosedSequences.local_compact X t h2 h3
  (@TopologyByExample.FanTightness.ClosedSequences.of_weak X t h1) h4).2
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md).
Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

By [weak Hausdorffness](weak-hausdorff-closed-sequences.md),
every converging sequence with its limit is closed.
Each point has a neighbourhood with compact, hence countably compact,
closure. Apply the [diagonal test](fan-tightness-network-diagonal.md).
$\blacksquare$
