---
name: Global cocountable coarsening of the circle
construction:
  operator: global-cocountable-coarsening
  args: [circle]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CocountableOpens Circle"
  module: TopologyByExample.Spaces.CocountableCircleSphere
forms:
  subject: the global cocountable coarsening of the circle
---
## Definition

On [the circle](../circle/index.md)
take the [global cocountable coarsening](../../operators/global-cocountable-coarsening.md).
The open sets are the empty set and the usual open sets with
countable complement.

## Description

The space is [hyperconnected](hyperconnected.md), yet retains the
[vanishing Euler characteristic](euler-characteristic-zero.md) of the circle.
