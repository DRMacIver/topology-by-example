---
name: "Finite excluded point space plus indiscrete pair"
aliases: []
construction:
  operator: sum
  args: [excluded-point-countable, indiscrete-pair]
lean:
  type: "TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.IndiscretePair
forms:
  subject: "the disjoint union of the finite excluded point space and the indiscrete pair"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [excluded point topology on a countable set](../excluded-point-countable/index.md) and the [two-point indiscrete space](../indiscrete-pair/index.md).

## Description

It is a disconnected, completely normal, semiregular finite non-T₀ space that is not extremally disconnected.
