---
name: Huge bridged real lines
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.BridgedRealLines.HugeBridgedRealLines.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.BridgedRealLines.HugeBridgedRealLines.nontrivial
lean:
  type: TopologyByExample.BridgedRealLines.HugeBridgedRealLines.Space
  module: TopologyByExample.Spaces.BridgedRealLines
forms:
  subject: the huge bridged real lines
---
## Definition

Let $I = \mathcal{P}(\mathcal{P}(\mathbb{R}))$ be a set of cardinality $2^{2^{\mathfrak{c}}}$ with a chosen base index $i_0 \in I$. Take the disjoint union $I \times \mathbb{R}$, adjoin a bridge point with left endpoint $(i, q_1)$ and right endpoint $(i, q_2)$ for each $i \in I$ and each ordered pair of distinct rationals $(q_1, q_2)$, and adjoin a bridge point with left endpoint $(i_0, 0)$ and right endpoint $(i, 1)$ for each $i \in I$. For $i=i_0$ the second family supplies an additional bridge distinct from the one with the same endpoints in the first family. Open sets are open on each real line and contain an open interval $(a_1 - \varepsilon, a_1)$ to the left of the left endpoint and an open interval $(a_2, a_2 + \varepsilon)$ to the right of the right endpoint (for some $\varepsilon > 0$) at every included bridge point.

## Description

This is a [locally 1-Euclidean](locally-one-euclidean.md), [$T_1$](t1.md), [non-Hausdorff](t2.md), [path-connected](path-connected.md), [strongly connected](strongly-connected.md) space that does not satisfy the [countable chain condition](countable-chain-condition.md) and does not have [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
