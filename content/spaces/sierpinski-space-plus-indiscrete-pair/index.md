---
name: "Sierpiński space plus indiscrete pair"
aliases: []
construction:
  operator: sum
  args: [sierpinski-space, indiscrete-pair]
lean:
  type: "Prop ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.IndiscretePair
forms:
  subject: "the disjoint union of the Sierpiński space and the indiscrete pair"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Sierpiński space](../sierpinski-space/index.md) and the [two-point indiscrete space](../indiscrete-pair/index.md).

## Description

It is a disconnected, completely normal, extremally disconnected finite non-T₀ space that is not semiregular.
