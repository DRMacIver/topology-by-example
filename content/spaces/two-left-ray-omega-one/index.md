---
name: Disjoint sum of two copies of the left ray topology on $\omega_1$
construction:
  operator: sum
  args: [left-ray-omega-one, left-ray-omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
forms:
  subject: 'the disjoint sum of two copies of the left ray topology on $\omega_1$'
---
## Definition

The [disjoint sum](../../operators/sum.md) of two copies of the
[left ray topology on $\omega_1$](../left-ray-omega-one/index.md).

## Description

As a disjoint sum of two nonempty spaces, this space is disconnected and therefore not
ultraconnected. However, no nonempty closed subset is compact, so its
[one-point compactification](../opc-two-left-ray-omega-one/index.md) is ultraconnected.
