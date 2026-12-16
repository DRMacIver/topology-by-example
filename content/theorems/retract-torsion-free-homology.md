---
name: Torsion-free homology passes to retracts
kind: general
concerns:
  properties: [torsion-free-homology]
status: lean
lean: TopologyByExample.torsionFreeHomology_of_retract
---
## Statement

Every retract of a space with
[torsion-free homology](../properties/torsion-free-homology.md)
has torsion-free homology.

## Proof

In each degree the inclusion of the retract induces an injection on
integral homology, since the retraction induces a left inverse.
Every subgroup of a torsion-free abelian group is torsion-free.
$\blacksquare$
