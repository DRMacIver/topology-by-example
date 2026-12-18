---
name: "Finite excluded point space with an isolated point"
aliases: []
construction:
  operator: sum
  args: [excluded-point-countable, one-point-space]
lean:
  type: "TopologyByExample.OpenExtension Bool ⊕ Unit"
  module: TopologyByExample.Theorems.ExcludedPointTopologies
forms:
  subject: "the finite excluded point space with an isolated point"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [excluded point topology on a countable set](../excluded-point-countable/index.md) and the [one-point space](../one-point-space/index.md).

## Description

It is a disconnected, completely normal, semiregular finite T₀ space that is not extremally disconnected.
