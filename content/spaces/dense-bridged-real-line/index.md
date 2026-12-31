---
name: Dense bridged real line
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.BridgedRealLines.DenseBridgedRealLine.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.BridgedRealLines.DenseBridgedRealLine.nontrivial
lean:
  type: TopologyByExample.BridgedRealLines.DenseBridgedRealLine.Space
  module: TopologyByExample.Spaces.BridgedRealLines
forms:
  subject: the dense bridged real line
---
## Definition

Take the real line $\mathbb{R}$ and adjoin, for each ordered pair of distinct rationals $(q_1, q_2)$ and each subset $S \subseteq \mathbb{R}$, a bridge point $b_{q_1, q_2, S}$. A set $U$ is open if $U \cap \mathbb{R}$ is open in the usual topology and every bridge point $b_{q_1, q_2, S} \in U$ is accompanied by an open interval $(q_1 - \varepsilon, q_1)$ to the left of $q_1$ and an open interval $(q_2, q_2 + \varepsilon)$ to the right of $q_2$ in $U \cap \mathbb{R}$ for some $\varepsilon > 0$.

## Description

This is a [locally 1-Euclidean](locally-one-euclidean.md), [$T_1$](t1.md), [non-Hausdorff](t2.md) space of [cardinality $2^{\mathfrak{c}}$](cardinality-2-to-c.md) that is [separable](separable.md), has [countable $\pi$-weight](countable-pi-weight.md), and is [strongly connected](strongly-connected.md).
