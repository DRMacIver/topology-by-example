---
name: Double of the Solomon space with repeated isolated levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SolomonVariantDouble.Space
  module: TopologyByExample.Spaces.SolomonVariantDouble
forms:
  subject: the double of the Solomon space with repeated isolated levels
---
## Definition

Let $Y$ be the [Solomon space with repeated isolated levels](../solomon-repeated-isolated-levels/index.md) and let $h:Y\to(0,1]$ be its height. In $Y\times\mathbb R$ take the union of the graphs $t=0$ and $t=\max(h(y)-1/2,0)$.

## Description

This [completely regular](completely-regular.md), [scattered](scattered.md) space is [countably metacompact](countably-metacompact.md). The two lifts of the apex admit [no clopen separation](totally-separated.md).
