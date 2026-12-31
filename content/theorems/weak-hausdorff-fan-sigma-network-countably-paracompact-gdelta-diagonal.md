---
name: 'A $G_\delta$ diagonal for countably paracompact weak Hausdorff spaces with countable fan tightness and a σ-locally finite network'
kind: implication
hypotheses: [weak-hausdorff, countable-fan-tightness, countably-paracompact, sigma-locally-finite-network]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.diagonal_cp
lean_proof: >-
  @TopologyByExample.FanTightness.ClosedSequences.diagonal_cp X t h3 h2 h4
  (@TopologyByExample.FanTightness.ClosedSequences.of_weak X t h1)
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md).
Suppose $X$ is [countably paracompact](../properties/countably-paracompact.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

Every convergent sequence with its limit is
[closed](weak-hausdorff-closed-sequences.md).
Apply the [diagonal test](fan-tightness-countably-paracompact-diagonal.md).
$\blacksquare$
