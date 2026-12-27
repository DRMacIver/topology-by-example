---
name: 'Compact open cylinders'
order: 14
when: [bottom]
status: lean
lean: TopologyByExample.RayPowers.compact_cylinder
---
## Statement

If $A$ has a least element, every [cylinder](cylinders.md) $C(x,F)$
is compact.

## Proof

Take the function $y$ agreeing with $x$ on $F$ and equal to the least
element elsewhere. It lies in the cylinder and is below every point
of it. By [specialisation](specialisation.md), any ambient open set
containing $y$ contains the whole cylinder. $\blacksquare$
