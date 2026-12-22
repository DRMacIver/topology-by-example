---
name: Nonempty biconnected spaces cannot have vanishing Euler characteristic
kind: implication
hypotheses: [biconnected]
conclusion: ~euler-characteristic-zero
conditions: [nonempty]
status: lean
lean: TopologyByExample.BiconnectedSpace.not_eulerCharacteristicZero
---
## Statement

No nonempty [biconnected](../properties/biconnected.md) space has
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

All [positive rational singular homology groups vanish](biconnected-positive-singular-homology.md).
The degree-zero group has a basis consisting of one point from each
path component, since boundaries of paths identify points in the same
component. With infinitely many components the finite-dimensionality
requirement fails. Otherwise the Euler characteristic is the number
of path components, which is positive by nonemptiness. $\blacksquare$
