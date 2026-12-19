---
name: Disjoint sum of the positive-dimensional tori
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RisingTori.Space
  module: TopologyByExample.Spaces.RisingTori
forms:
  subject: the disjoint sum of the positive-dimensional tori
---
## Definition

For each positive integer $n$, let $T_n$ be the product of $n$ copies of
the [circle](../circle/index.md). Take the disjoint sum of the spaces $T_n$.

## Description

This [completely metrizable](completely-metrizable.md) space is
[strongly locally homogeneous](strongly-locally-homogeneous.md).
Its [open components](open-components.md) give
[infinitely many orbits](finitely-many-orbits.md) under the homeomorphism group.
