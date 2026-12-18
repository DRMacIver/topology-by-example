---
name: Nonvanishing Euler characteristic for aspherical spaces with finite fundamental groups
kind: implication
hypotheses: [aspherical, finite-fundamental-group]
conclusion: ~euler-characteristic-zero
conditions: [nonempty]
status: lean
lean: TopologyByExample.AveragedCones.not_euler
---
## Statement

No nonempty [aspherical](../properties/aspherical.md) space with
[finite fundamental groups](../properties/finite-fundamental-group.md)
has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

The [positive rational homology groups vanish](aspherical-finite-pi1-positive-rational-homology.md).
The degree-zero group has a basis indexed by the path components.
If it is finite-dimensional, the Euler characteristic therefore counts
the path components, of which there is at least one. $\blacksquare$
