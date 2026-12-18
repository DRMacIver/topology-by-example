---
name: "Finite particular point space with an isolated point"
aliases: []
construction:
  operator: sum
  args: [particular-point-finite, one-point-space]
lean:
  type: "TopologyByExample.ClosedExtension Bool ⊕ Unit"
  module: TopologyByExample.Theorems.ParticularPointTopologies
forms:
  subject: "the finite particular point space with an isolated point"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [finite particular point topology with at least three points](../particular-point-finite/index.md) and the [one-point space](../one-point-space/index.md).

## Description

It is a disconnected, extremally disconnected finite T₀ space that is not normal.
