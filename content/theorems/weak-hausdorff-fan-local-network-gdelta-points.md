---
name: '$G_\delta$ points in weak Hausdorff spaces with fan tightness and local countable networks'
kind: implication
hypotheses: [weak-hausdorff, countable-fan-tightness, locally-countable-network]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.local_point
lean_proof: >-
  @TopologyByExample.FanTightness.ClosedSequences.local_point X t h2 h3
  (@TopologyByExample.FanTightness.ClosedSequences.of_weak X t h1)
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md).
Suppose $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
and [a countable network near each point](../properties/locally-countable-network.md).
Then $X$ has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

By [weak Hausdorffness](weak-hausdorff-closed-sequences.md),
every converging sequence with its limit is closed.
Choose an open neighbourhood $U$ of $x$ with a countable network.
Both the closed sequence condition and fan tightness pass to $U$.
A countable network is [σ-locally finite](countable-network-implies-sigma-locally-finite-network.md),
so the [network test](fan-tightness-network-compact-gdelta.md)
makes $\{x\}$ a $G_\delta$ in $U$. Since $U$ is open it is also
a $G_\delta$ in $X$. $\blacksquare$
