---
name: One-point compactification of two copies of the left ray topology on $\omega_1$
construction:
  operator: one-point-compactification
  args: [two-left-ray-omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)
  module: TopologyByExample.Operators.CoreOnePointTransfers
forms:
  subject: 'the one-point compactification of two copies of the left ray topology on $\omega_1$'
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the
[disjoint sum of two copies of the left ray topology on $\omega_1$](../two-left-ray-omega-one/index.md).

## Description

Because no nonempty closed subset of the disjoint sum of two copies of the left ray topology on
$\omega_1$ is compact, the only open neighbourhood of $\infty$ is the whole space. Hence $\infty$
lies in the closure of every point, making the one-point compactification
[ultraconnected](ultraconnected.md) even though the summand space is disconnected and thus not
ultraconnected.
