---
name: The fundamental group has order two
status: lean
lean: TopologyByExample.UpperSigns.fundamentalGroup
order: 1
---
## Statement

The fundamental group at every point is cyclic of order two.

## Proof

Lift loops to the [double cover](../aspherical.md) and record whether
the endpoint agrees with the starting assignment or its reversal.
Homotopy lifting preserves the endpoint sign, and concatenating loops
multiplies the signs. Both signs occur since
the covering space is path connected, and a closed lift contracts
since the covering space is simply connected. Both facts follow
from the [contractions of compact inclusions](../aspherical.md).
$\blacksquare$
