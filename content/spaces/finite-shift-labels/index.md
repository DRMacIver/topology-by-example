---
name: Finite labellings by the shift group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FiniteShiftLabels.nonempty}
lean:
  type: TopologyByExample.FiniteShiftLabels.Space
  module: TopologyByExample.Spaces.FiniteShiftLabels
forms:
  subject: the space of finite labellings by the shift group
---
## Definition

Let $G$ be the [shift group](../shift-labels/index.md). Take all
functions into $G$ on nonempty finite subsets of $\mathbb N$,
ordered by extension. Give this set $E$ the topology of upward sets
and take the quotient by simultaneous left translation of all labels
by one element of $G$. This action preserves the extension order.

## Description

The quotient is [countable](countable.md),
[metacompact](metacompact.md) and [aspherical](aspherical.md).
Its [fundamental group](results/fundamental-group.md) [has torsion](torsion-free-fundamental-group.md),
while its [integral homology](results/homology.md) is that of a circle.
