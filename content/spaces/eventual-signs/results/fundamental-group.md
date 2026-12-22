---
name: The fundamental group has order two
status: lean
lean: TopologyByExample.EventualSigns.fundamentalGroup
order: 1
---
## Statement

At every point the fundamental group is cyclic of order two.

## Proof

Lift a loop to the [contractible double cover](../aspherical.md).
The endpoint records whether the loop preserves or reverses signs.
Both possibilities occur by path connectedness upstairs. This gives
a homomorphism onto the sign group. A loop in its kernel lifts to a
loop and hence contracts. $\blacksquare$
