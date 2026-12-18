---
name: "Sierpiński square plus indiscrete pair"
aliases: []
construction:
  operator: sum
  args: [sierpinski-square, indiscrete-pair]
lean:
  type: "(Prop × Prop) ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.IndiscretePair
forms:
  subject: "the disjoint union of the square of the Sierpiński space and the indiscrete pair"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [square of the Sierpiński space](../sierpinski-square/index.md) and the [two-point indiscrete space](../indiscrete-pair/index.md).

## Description

It is a disconnected, normal, extremally disconnected finite non-T₀ space that is not completely normal.
