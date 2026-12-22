---
name: Finite generation of homology for aspherical spaces with finite torsion-free fundamental groups
kind: general
concerns:
  properties: [aspherical, finite-fundamental-group, torsion-free-fundamental-group, finitely-generated-homology]
status: lean
lean: TopologyByExample.ComponentHomology.fg_iff
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md) with
[finite](../properties/finite-fundamental-group.md)
[torsion-free](../properties/torsion-free-fundamental-group.md)
fundamental groups. Then $X$ has
[finitely generated total homology](../properties/finitely-generated-homology.md)
if and only if it has finitely many path components.

## Proof

Finite torsion-free groups are trivial, so all positive homotopy groups
vanish. Hence so does
[positive integral homology](trivial-positive-homotopy-implies-trivial-positive-homology.md).
The free abelian group $H_0(X;\mathbb Z)$ on the path components is
finitely generated exactly when this basis is finite. $\blacksquare$
