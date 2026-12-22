---
name: Strongly connected spaces are connected
kind: implication
hypotheses: [strongly-connected]
conclusion: connected
status: lean
lean: TopologyByExample.StronglyConnectedSpace.preconnectedSpace
cross_ids:
  pi-base: [T000079]
---
## Statement

Every [strongly connected](../properties/strongly-connected.md) space is
[connected](../properties/connected.md).

## Proof

Let $X$ be strongly connected, and let $g$ be a continuous map from $X$ to the
two-point discrete space $\{0, 1\}$. The inclusion of $\{0, 1\}$ in $\mathbb{R}$ is
continuous, since every map from a discrete space is, so $g$ followed by it is a
continuous real function on $X$. That function is constant, so $g$ is constant. By
the equivalent form of [connectedness](../properties/connected.md) by maps to $\{0, 1\}$,
$X$ is connected. $\blacksquare$
