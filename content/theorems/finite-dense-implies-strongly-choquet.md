---
name: A finite dense subset suffices for the strong Choquet game
kind: general
concerns:
  properties: [strongly-choquet]
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_finite_dense
---
## Statement

A space with a finite dense subset is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

Return each marked neighbourhood unchanged. These neighbourhoods
form a decreasing sequence, and each meets the finite dense set.
Some point of that set must therefore belong to every neighbourhood
in the play. $\blacksquare$
