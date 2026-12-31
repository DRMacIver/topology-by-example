---
name: '$G_\delta$ points in pseudoradial spaces with unique sequential limits, countable fan tightness and local countable networks'
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits, countable-fan-tightness, locally-countable-network]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.local_point
lean_proof: >-
  @TopologyByExample.FanTightness.ClosedSequences.local_point X t h3 h4
  (@TopologyByExample.FanTightness.ClosedSequences.of_pseudo X t h1 h2)
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Suppose $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
and [a countable network near each point](../properties/locally-countable-network.md).
Then $X$ has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

By [pseudoradiality and uniqueness](pseudoradial-us-closed-sequences.md),
every converging sequence with its limit is closed.
Choose an open neighbourhood $U$ of $x$ with a countable network.
Both the closed sequence condition and fan tightness pass to $U$.
A countable network is [σ-locally finite](countable-network-implies-sigma-locally-finite-network.md),
so the [network test](fan-tightness-network-compact-gdelta.md)
makes $\{x\}$ a $G_\delta$ in $U$. Since $U$ is open it is also
a $G_\delta$ in $X$. $\blacksquare$
