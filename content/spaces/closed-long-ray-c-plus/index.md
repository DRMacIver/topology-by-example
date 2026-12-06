---
name: Closed $\mathfrak{c}^+$-long ray
aliases: [Supercontinuum closed long ray]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.ClosedLongRayCPlus.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.ClosedLongRayCPlus.nontrivial
lean:
  type: TopologyByExample.ClosedLongRayCPlus.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
forms:
  subject: the closed $\mathfrak{c}^+$-long ray
---
## Definition

Let $\kappa = (\mathfrak{c}^+)^{\mathrm{ord}}$ be the initial ordinal of the successor cardinal $\mathfrak{c}^+$. The **closed $\mathfrak{c}^+$-long ray** is the lexicographic product $\kappa \times [0, 1)$ with a top point $\infty$ adjoined, equipped with the order topology.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), and [linearly orderable](../../properties/linearly-orderable.md). Its open segments $(\alpha, 0)$ to $(\alpha, 1)$ form $\mathfrak{c}^+$ pairwise disjoint nonempty open sets, so it fails both the [countable chain condition](../../properties/countable-chain-condition.md) and [weight at most continuum](../../properties/weight-at-most-c.md), while failing [countable tightness](../../properties/countable-tightness.md) at the top point $\infty$.
