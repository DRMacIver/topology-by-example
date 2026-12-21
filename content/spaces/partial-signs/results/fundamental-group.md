---
name: The fundamental group has order two
status: lean
lean: TopologyByExample.PartialSigns.fundamentalGroup
order: 1
---
## Statement

The fundamental group at each point is cyclic of order two.

## Proof

Lift loops to the [contractible double cover](../aspherical.md).
The endpoint records whether the lift returns to its starting point
or reverses all signs. Both possibilities occur by path connectedness
upstairs. Returning lifts contract, and concatenation multiplies the
signs. $\blacksquare$
