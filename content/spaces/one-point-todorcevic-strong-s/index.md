---
name: One-point compactification of Todorčević's strong S-space
aliases: []
construction:
  operator: one-point-compactification
  args: [todorcevic-strong-s-space]
requires: [bounding-number-aleph-one]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
lean:
  type: TopologyByExample.OnePointTodorcevicStrongS
  module: TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
forms:
  subject: the one-point compactification of Todorčević's strong S-space
---
## Definition

Assume [$\mathfrak{b} = \aleph_1$](../../axioms/bounding-number-aleph-one.md). The space is the [one-point compactification](../../operators/one-point-compactification.md) of [Todorčević's strong S-space](../todorcevic-strong-s-space/index.md).

## Description

Because Todorčević's strong S-space is locally compact, Hausdorff, scattered, completely normal, hereditarily separable, and not Lindelöf, its one-point compactification is compact, Hausdorff, scattered, zero-dimensional, completely normal, and hereditarily separable, yet not first countable and not hereditarily paracompact. Using the continuous injection into the Baire space $\mathbb{N}^{\mathbb{N}}$ given by the unbounded scale, it is also [Fréchet–Urysohn](frechet-urysohn.md).
