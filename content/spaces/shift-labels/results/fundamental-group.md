---
name: The fundamental group is the shift group
status: lean
lean: TopologyByExample.ShiftLabels.fundamentalGroup
order: 1
---
## Statement

The fundamental group at each point is isomorphic to the
[group of labels](../index.md) $G$.

## Proof

Choose a lift of the basepoint in the [contractible covering space](../aspherical.md).
Lifting a loop gives an endpoint obtained by a unique left translation
of that lift. Homotopy lifting preserves the endpoint. Concatenation
corresponds to composition of translations, with inversion identifying
the opposite group with $G$ if the opposite order of multiplication
is used. All translations occur by path connectedness upstairs, and
loops returning to the same lift contract there. $\blacksquare$
