---
name: Uniform cone with lexicographic height over Vaughan's space
construction:
  operator: pathless-cone
  args: [vaughan-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PathlessConeVaughan.Space
  module: TopologyByExample.Spaces.FrontierSpaces5
forms:
  subject: the uniform cone with lexicographic height over Vaughan's space
---
## Definition

Let $V$ be [Vaughan's space](../vaughan-space/index.md), and let $K = [0, 1]^{\mathbb{N}}$ be the [lexicographically ordered Hilbert cube](../lexicographic-hilbert-cube/index.md) with least point $0_K$ and greatest point $1_K$. The space is the [uniform cone with lexicographic height](../../operators/pathless-cone.md) $X = C_K(V) = \{v\} \cup (V \times (K \setminus \{0_K\}))$ over $V$.

## Description

This space is [Tychonoff](tychonoff-space.md), [connected](connected.md), [first countable](first-countable.md), [ω-bounded](omega-bounded.md), and [totally path disconnected](totally-path-disconnected.md), but is [not collectionwise normal](collectionwise-normal.md).
