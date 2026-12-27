---
name: 'An α-left ordering from a Gδ-diagonal'
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.RayPowers.diagonal_left_order
---
## Statement

Every space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
is [$\alpha$-expanded](closed-ray-power-injection.md).

## Proof

Use the [continuous injection](closed-ray-power-diagonal.md) into a
countable power of a closed-ray space and pull back its
[lexicographic order](closed-ray-power-injection.md). $\blacksquare$
