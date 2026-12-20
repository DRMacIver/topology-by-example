---
name: Compact coherence from pseudoradiality, countable fan tightness and a σ-locally finite network
kind: implication
hypotheses: [sigma-locally-finite-network, countable-fan-tightness, pseudoradial]
conclusion: k1-space
status: lean
lean: TopologyByExample.NetworkRadial.compactlyCoherent_of_fan
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [$k_1$-space](../properties/k1-space.md).

## Proof

If $A\subseteq X$ is not closed, some transfinite sequence in $A$
converges to a point $x\notin A$. The
[compact witness for the limit](network-fan-compact-trace.md)
gives a compact set $K$ containing $x$ such that
$x\in\overline{K\cap A}$. Thus $K\cap A$ is not closed in $K$.
$\blacksquare$
