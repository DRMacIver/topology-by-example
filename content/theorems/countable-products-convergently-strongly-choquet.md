---
name: Countable products of convergently strongly Choquet spaces
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.pi
concerns:
  properties: [convergently-strongly-choquet]
---
## Statement

A countable product of [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) spaces is convergently strongly Choquet.

## Proof

Assign the coordinates distinct natural numbers as starting rounds. At each round feed the projections of the marked move to all strategies that have started. Refine the move to a basic open box about its mark and intersect this box with the inverse images of the active replies. This gives an open reply because only finitely many strategies are active.

Each coordinate play is legal, and its limit belongs to the projections of all moves by nestedness, even those before its starting round. Thus the tuple of limits lies in every chosen box, since the next move lies inside the box. Given a basic neighbourhood of the tuple, wait until all its finitely many restricted coordinates have started and their projected moves lie in the required opens. The corresponding move refines the neighbourhood. $\blacksquare$
