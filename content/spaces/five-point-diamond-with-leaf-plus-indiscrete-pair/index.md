---
name: "Five-point diamond with leaf plus indiscrete pair"
aliases: []
construction:
  operator: sum
  args: [five-point-diamond-with-leaf, indiscrete-pair]
lean:
  type: "TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.FiniteT0Wave2
forms:
  subject: "the disjoint union of the five-point diamond with leaf and the indiscrete pair"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [five-point diamond with leaf](../five-point-diamond-with-leaf/index.md) and the [two-point indiscrete space](../indiscrete-pair/index.md).

## Description

It is a disconnected, normal finite non-T₀ space that is neither completely normal, nor semiregular, nor extremally disconnected.
