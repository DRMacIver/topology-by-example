---
name: Nonvanishing Euler characteristic for aspherical spaces with finite torsion-free fundamental groups
kind: implication
hypotheses: [aspherical, finite-fundamental-group, torsion-free-fundamental-group]
conclusion: ~euler-characteristic-zero
conditions: [nonempty]
status: lean
lean: TopologyByExample.ComponentHomology.not_euler
---
## Statement

No nonempty [aspherical](../properties/aspherical.md) space with
[finite](../properties/finite-fundamental-group.md)
[torsion-free](../properties/torsion-free-fundamental-group.md)
fundamental groups has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

Each fundamental group is trivial, since all its elements have finite
order. Asphericity gives vanishing of the higher homotopy groups, so
[positive rational homology vanishes](trivial-positive-homotopy-implies-trivial-positive-homology.md).
If the rational homology groups are finite-dimensional, the Euler
characteristic therefore counts the path components. There is at least
one. $\blacksquare$
