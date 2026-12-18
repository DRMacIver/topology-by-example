---
name: "Pseudocircle plus indiscrete pair"
aliases: []
construction:
  operator: sum
  args: [pseudocircle, indiscrete-pair]
lean:
  type: "TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.IndiscretePair
forms:
  subject: "the disjoint union of the pseudocircle and the indiscrete pair"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [pseudocircle](../pseudocircle/index.md) and the [two-point indiscrete space](../indiscrete-pair/index.md).

## Description

It is a disconnected finite non-T₀ space that is neither normal, nor semiregular, nor extremally disconnected.
