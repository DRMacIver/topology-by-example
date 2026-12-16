---
name: 'Nonempty door spaces cannot have vanishing Euler characteristic'
kind: implication
hypotheses: [door]
conclusion: ~euler-characteristic-zero
conditions: [nonempty]
status: lean
lean: TopologyByExample.DoorSpace.not_eulerCharacteristicZero
---
## Statement

No nonempty [door](../properties/door.md) space has
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

All [positive singular homology groups vanish](door-positive-singular-homology.md).
If the rational homology groups are finite-dimensional, the Euler
characteristic is therefore the dimension of $H_0(X;\mathbb Q)$,
the positive number of path components. $\blacksquare$
