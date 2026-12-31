---
name: 'The $G_\delta$ property for countably paracompact pseudoradial spaces with unique sequential limits, countable fan tightness and a σ-locally finite network'
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits, countable-fan-tightness, countably-paracompact, sigma-locally-finite-network]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.closed_gdelta
lean_proof: >-
  @TopologyByExample.FanTightness.ClosedSequences.closed_gdelta X t h4 h3 h5
  (@TopologyByExample.FanTightness.ClosedSequences.of_pseudo X t h1 h2)
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Suppose $X$ is [countably paracompact](../properties/countably-paracompact.md)
and has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

Every convergent sequence with its limit is
[closed](pseudoradial-us-closed-sequences.md).
For a closed set $S$ and $x\notin S$, the closures of any decreasing
sequence of sets shrinking to $x$ [also shrink to $x$](fan-tightness-countably-paracompact-shrinking.md).
Thus some closure misses $S$, so $S$ passes the
[network test](shrinking-network-gdelta.md).
$\blacksquare$
