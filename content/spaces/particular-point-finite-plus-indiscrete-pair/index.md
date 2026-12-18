---
name: "Finite particular point space plus indiscrete pair"
aliases: []
construction:
  operator: sum
  args: [particular-point-finite, indiscrete-pair]
lean:
  type: "TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.IndiscretePair
forms:
  subject: "the disjoint union of the finite particular point space and the indiscrete pair"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [finite particular point topology with at least three points](../particular-point-finite/index.md) and the [two-point indiscrete space](../indiscrete-pair/index.md).

## Description

It is a disconnected, extremally disconnected finite non-T₀ space that is not normal.
