---
name: 'A $G_\delta$ diagonal for countably paracompact pseudoradial spaces with unique sequential limits, countable fan tightness and a σ-locally finite network'
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits, countable-fan-tightness, countably-paracompact, sigma-locally-finite-network]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.diagonal_cp
lean_proof: >-
  @TopologyByExample.FanTightness.ClosedSequences.diagonal_cp X t h4 h3 h5
  (@TopologyByExample.FanTightness.ClosedSequences.of_pseudo X t h1 h2)
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Suppose $X$ is [countably paracompact](../properties/countably-paracompact.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

Every convergent sequence with its limit is
[closed](pseudoradial-us-closed-sequences.md).
Apply the [diagonal test](fan-tightness-countably-paracompact-diagonal.md).
$\blacksquare$
