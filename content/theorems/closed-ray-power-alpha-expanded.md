---
name: 'An $\alpha$-left ordering from a $G_\delta$-diagonal'
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.RayPowers.diagonal_left_order
references:
  - source: gerlits-nagy-1980-alpha-left
    locator: 'Section 2 and Theorem 2, p. 202'
    note: 'The theorem for spaces with a semi-$G_\delta$ diagonal, and a more general form.'
---
## Statement

Every space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
is [$\alpha$-expanded](closed-ray-power-injection.md).

## Proof

Use the [continuous injection](closed-ray-power-diagonal.md) into a
countable power of a closed-ray space and pull back its
[lexicographic order](closed-ray-power-injection.md). $\blacksquare$
