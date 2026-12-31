---
name: '$G_\delta$ points in weak Hausdorff spaces with fan tightness and a σ-locally finite network'
kind: implication
hypotheses: [weak-hausdorff, countable-fan-tightness, sigma-locally-finite-network]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.point
lean_proof: >-
  @TopologyByExample.FanTightness.ClosedSequences.point X t h2 h3
  (@TopologyByExample.FanTightness.ClosedSequences.of_weak X t h1)
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md).
Suppose $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
and [a σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

By [weak Hausdorffness](weak-hausdorff-closed-sequences.md),
every converging sequence with its limit is closed.
Apply the [network test](fan-tightness-network-compact-gdelta.md) to
each singleton, which is compact. $\blacksquare$
