---
name: One-point compactification of the Franklin–Rajagopalan space
aliases: []
construction:
  operator: one-point-compactification
  args: [franklin-rajagopalan-space]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
lean:
  type: TopologyByExample.CompactFranklinRajagopalan
  module: TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
forms:
  subject: the one-point compactification of the Franklin–Rajagopalan space
---
## Definition

The space is the [one-point compactification](../../operators/one-point-compactification.md) of the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md).

## Description

Because the Franklin–Rajagopalan space is locally compact, Hausdorff, scattered, separable, and sequentially compact, its one-point compactification is a compact, Hausdorff, scattered, separable, sequentially compact space of cardinality and weight at most continuum. Every countable subset of the ordinal indices has compact closure while the full index set is closed and non-compact, so the space fails [countable tightness](countable-tightness.md) and is [not radial](radial.md).
